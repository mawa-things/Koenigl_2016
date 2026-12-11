# Optionaler Abgleich mit dem unveröffentlichten Quellordner.
# Liest die Quelldateien ohne Makroausführung. Schreibt ausschließlich bei --export.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 1:2, dir.exists(args[1]))
export <- length(args) == 2L && args[2L] == "--export"
root <- normalizePath(args[1L])
source("aufbereitung/lesen.R", encoding = "UTF-8")
paths <- c(ba = "Bachelorarbeit", fwpf = "FWPF Licht am Modell")
get_files <- function(pattern) {
  files <- unlist(lapply(paths, function(x) Sys.glob(file.path(root, x, pattern))),
                  use.names = FALSE)
  files[order(stringi::stri_trans_nfc(files), method = "radix")]
}
base <- function(f) stringi::stri_trans_nfc(basename(f))
work <- function(f) ifelse(startsWith(f, file.path(root, paths["ba"])), "ba", "fwpf")
index <- function(path) readr::read_csv(path, col_types = readr::cols(
  .default = readr::col_character()), na = "", progress = FALSE)
save_or_check <- function(d, path) {
  f <- if (export) path else tempfile(fileext = ".csv")
  readr::write_csv(d, f, na = "", num_threads = 1)
  stopifnot(sha(f) == sha(path))
}

# Für Materialcodes ist das Feld Bez: maßgeblich. Der erste Blattname ist irreführend.
samples <- index("daten/reflexion/proben.csv")
orig <- index("herkunft/reflexion.csv")
stopifnot(identical(samples$code, orig$code), nrow(orig) == 94L)
books <- file.path(root, paths[orig$collection], "01_Reflexionsgrade", orig$workbook)
overview <- cells(books[1L], "A7:I75", "Musterübersicht",
                  c("numeric", rep("text", 6), "numeric", "numeric"))
stopifnot(identical(overview[[1L]], as.numeric(1:69)),
          identical(orig$sheet[1:69], sprintf("Probe%02d", 1:69)))
fields <- c("code", "brand", "material", "colour", "product", "article")
for (i in seq_along(fields)) {
  stopifnot(identical(overview[[i + 1L]], samples[[fields[i]]][1:69]))
}
stopifnot(max(abs(overview[[8]] - as.numeric(samples$R_pct[1:69]))) < 1e-12,
          max(abs(overview[[9]] - as.numeric(samples$Rmel_pct[1:69]))) < 1e-12)
for (i in seq_len(nrow(orig))) {
  f <- file.path(dirname(books[i]), "02_Reflexionsmessungen_Excel Einzeldateien",
                 orig$original[i])
  v <- reflection(f)
  stopifnot(v$code == samples$code[i], sha(f) == orig$sha256_original[i],
            sha(books[i]) == orig$sha256_workbook[i],
            identical(v, reflection(books[i], orig$sheet[i])),
            identical(v, reflection(paste0("daten/reflexion/xlsx/", v$code, ".xlsx"))))
}

# Versuchscodes aus den Messprotokollen, vereinheitlicht mit den Reflexionsproben.
model_id <- function(f) {
  x <- tools::file_path_sans_ext(base(f))
  x <- sub(" Fehler$", "", x)
  x <- sub(" Messgerät weiter entfernt$", "_distanz", x)
  x <- sub("^Referenz Strahler_", "STRAHLER_", x)
  x <- sub("^Referenz_([0-9]{2})([0-9]{2})([0-9]{2})$", "REF_20\\1-\\2-\\3", x)
  x <- sub("^W1_", "W_", x)
  x <- sub("^([YGRB])1-0[_-]", "\\1_", x)
  x <- sub("^([YGRB])1-([0-9]+)[_-]", "\\1\\2_", x)
  x <- sub("^W0,97_([YGRB])0,03-0_", "W97-\\103_", x)
  x <- sub("^R0,5-0_B0,5-0_", "R50-B50_", x)
  x <- sub("^YG0,17-0_RB0,33-0_", "Y17-G17-R33-B33_", x)
  sub("_(2700|5000)(_|$)", "_\\1K\\2", x)
}
spc <- get_files("02*/01*/*.spc")
xls <- get_files("02*/02*/*.xlsx")
ids <- model_id(spc)
stopifnot(length(spc) == 90L, length(xls) == 97L, !anyDuplicated(ids),
          all(grepl("^[A-Z0-9_-]+(_distanz)?$", ids)))
records <- lapply(spc, specbos)
y <- vapply(records, function(s) s$value[seq(1, 401, 5)], numeric(81))
q <- vapply(records, function(s) s$quantity, "")
stopifnot(!anyDuplicated(t(y)))

# Jeder Export muss unter allen SPC-Dateien genau einen Treffer haben.
# Der Dateiname allein reicht bei Wiederholungen und nachträglichen Exporten nicht.
read_export <- function(f) {
  z <- cells(f, "A1:B203")
  a <- z[[1L]]
  b <- z[[2L]]
  val <- function(key) {
    stopifnot(sum(a %in% key) == 1L)
    b[a %in% key]
  }
  j <- which(a == "Wavelength [nm]")
  stopifnot(length(j) == 1L, j %in% c(64L, 122L))
  signal <- cells(f, sprintf("A%d:B%d", j + 1L, j + 81L), types = "numeric")
  stopifnot(identical(signal[[1L]], seq(380, 780, 5)), all(is.finite(signal[[2L]])))
  unit <- val("Wavelength [nm]")
  kind <- if (unit %in% c("Ee [W/(sqm*nm)]", "Spectral Irradiance [W/(sqm*nm)]")) {
    "Ee"
  } else {
    stopifnot(unit %in% c("Le [W/(sr*sqm*nm)]", "Spectral Radiance [W/(sr*sqm*nm)]"))
    "Le"
  }
  dif <- apply(abs(y - signal[[2L]]), 2L, max)
  i <- which(dif < 1e-12 & q == kind)
  stopifnot(length(i) == 1L, ids[i] == model_id(f))
  day <- val("Date")
  date <- if (grepl("^[0-9]+$", day)) as.Date(as.numeric(day), origin = "1899-12-30") else
    as.Date(day, "%d.%m.%Y")
  sec <- round(as.numeric(val("Time")) * 86400)
  clock <- sprintf("%02d:%02d:%02d", sec %/% 3600, sec %% 3600 %/% 60, sec %% 60)
  info <- data.frame(id = ids[i], collection = work(f), xlsx = base(f),
                     name_in_xlsx = val("Name"), spc = base(spc[i]), date = as.character(date),
                     time = clock, integration_ms = as.numeric(val("Integration Time [ms]")),
                     CCT_export_K = as.numeric(val("Correlated Colour Temp. (CCT) [K]")),
                     range = sprintf("A%d:B%d", j + 1L, j + 81L),
                     sha256_xlsx = sha(f), sha256_spc = sha(spc[i]))
  # Die Nebenwerte bleiben pro Export nachvollziehbar, auch bei abweichender CCT.
  rows <- which(seq_along(a) < j & !is.na(a) & !is.na(b) &
                  !a %in% c("Name", "Date", "Time", "Integration Time [ms]",
                            "Correlated Colour Temp. (CCT) [K]"))
  extra <- data.frame(id = ids[i], collection = work(f), xlsx = base(f),
                      row = rows, field = a[rows], value = b[rows])
  list(info = info, extra = extra, delta = dif[i])
}
all_exports <- lapply(xls, read_export)
meta <- do.call(rbind, lapply(all_exports, "[[", "info"))
extra <- do.call(rbind, lapply(all_exports, "[[", "extra"))
stopifnot(!anyNA(meta), setequal(meta$id, ids), sum(table(meta$id) == 2L) == 7L)
for (key in ids) {
  same <- meta[meta$id == key, c("date", "time", "integration_ms", "sha256_spc")]
  stopifnot(nrow(unique(same)) == 1L)
}
m <- meta[match(ids, meta$id), c("id", "date", "time", "integration_ms")]
m$collection <- ifelse(q == "Le", "ba+fwpf", work(spc))
m$quantity <- q
m$setting_K <- as.integer(ifelse(grepl("K", ids), sub(".*_([0-9]+)K.*", "\\1", ids), NA))
m$sample_code <- sub("_.*", "", ids)
m$sample_code[!m$sample_code %in% samples$code] <- NA_character_
m$flag <- ifelse(grepl("Fehler", base(spc)), "fehlerhinweis",
                 ifelse(grepl("_distanz$", ids), "abstand", ""))
m$flag[m$flag == ""] <- NA_character_
m <- m[c("id", "collection", "quantity", "sample_code", "setting_K", "date",
         "time", "integration_ms", "flag")]
dest <- paste0("daten/modell/spc/", ids, ".spc")
if (export) stopifnot(all(file.copy(spc, dest, overwrite = TRUE, copy.mode = FALSE)))
stopifnot(identical(unname(vapply(spc, sha, "")), unname(vapply(dest, sha, ""))))
save_or_check(m, "daten/modell/messungen.csv")
save_or_check(meta, "herkunft/modell.csv")
save_or_check(extra, "herkunft/geraetewerte.csv")
message("94 Proben, 97 Exporte und 90 SPC-Dateien abgeglichen. Größte absolute ",
        "Abweichung am 5-nm-Raster: ", max(vapply(all_exports, "[[", 0, "delta")))
