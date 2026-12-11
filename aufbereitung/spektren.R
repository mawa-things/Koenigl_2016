# Aufruf im Hauptordner. Ohne --export werden die Dateien nur gelesen.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 0L || identical(args, "--export"))
export <- length(args) == 1L
source("aufbereitung/lesen.R", encoding = "UTF-8")
message(R.version.string, " / readxl ", packageVersion("readxl"),
        " / readr ", packageVersion("readr"), " / digest ", packageVersion("digest"))

check_csv <- function(d, path) {
  if (export) readr::write_csv(d, path, na = "", num_threads = 1)
  # Zeichenketten (etwa mit führenden Nullen) nicht als Zahlen erraten.
  types <- vapply(d, function(x) if (is.numeric(x)) "d" else "c", "")
  a <- readr::read_csv(path, col_types = paste0(types, collapse = ""),
                       na = "", progress = FALSE, num_threads = 1)
  stopifnot(identical(names(a), names(d)), nrow(a) == nrow(d),
            !nrow(readr::problems(a)))
  for (k in names(d)) {
    if (is.numeric(d[[k]])) {
      stopifnot(all(is.finite(a[[k]])), all(abs(a[[k]] - d[[k]]) < 1e-12))
    } else stopifnot(identical(a[[k]], d[[k]]))
  }
}
read_index <- function(path) readr::read_csv(path, col_types = readr::cols(
  .default = readr::col_character()), na = "", progress = FALSE)
samples <- read_index("daten/reflexion/proben.csv")
measurements <- read_index("daten/modell/messungen.csv")
orig_r <- read_index("herkunft/reflexion.csv")
orig_m <- read_index("herkunft/modell.csv")
stopifnot(nrow(samples) == 94L, !anyDuplicated(samples$code),
          !anyDuplicated(samples$name_de), !anyDuplicated(samples$name_en),
          identical(samples$code, orig_r$code),
          identical(samples$code[samples$group == "ncs"], sprintf("WF%02d", 1:18)),
          sum(samples$group == "interior") == 51L, sum(samples$group == "paint") == 25L,
          nrow(measurements) == 90L, !anyDuplicated(measurements$id),
          nrow(orig_m) == 97L, setequal(orig_m$id, measurements$id),
          sum(table(orig_m$id) == 2L) == 7L, max(table(orig_m$id)) == 2L)

xlsx <- file.path("daten/reflexion/xlsx", paste0(samples$code, ".xlsx"))
stopifnot(setequal(xlsx, list.files("daten/reflexion/xlsx", full.names = TRUE)))
r <- vapply(seq_along(xlsx), function(i) {
  x <- reflection(xlsx[i])
  stopifnot(x$code == samples$code[i], sha(xlsx[i]) == orig_r$sha256_repository[i])
  x$value
}, numeric(41))
stopifnot(!anyDuplicated(t(r)))
check_csv(data.frame(code = rep(samples$code, each = 41L), wavelength_nm = 380L +
                       rep(0:40 * 10L, ncol(r)), reflectance_pct = as.vector(r)),
          "daten/reflexion/spektren.csv")

spc <- file.path("daten/modell/spc", paste0(measurements$id, ".spc"))
stopifnot(setequal(spc, list.files("daten/modell/spc", full.names = TRUE)))
s <- vapply(seq_along(spc), function(i) {
  x <- specbos(spc[i])
  stopifnot(x$quantity == measurements$quantity[i],
            all(orig_m$sha256_spc[orig_m$id == measurements$id[i]] == sha(spc[i])))
  x$value
}, numeric(401))
stopifnot(!anyDuplicated(t(s)))
for (q in c("Ee", "Le")) {
  rows <- which(measurements$quantity == q)
  stopifnot(length(rows) == if (q == "Ee") 88L else 2L)
  out <- data.frame(id = rep(measurements$id[rows], each = 401L),
                    wavelength_nm = rep(380:780, length(rows)),
                    value = as.vector(s[, rows]))
  names(out)[3L] <- if (q == "Ee") "Ee_W_m2_nm" else "Le_W_m2_sr_nm"
  check_csv(out, paste0("daten/modell/", q, ".csv"))
}
message("Geprüft: ", ncol(r), " Reflexionsspektren (", length(r),
        " Werte) und ", ncol(s), " Lichtspektren (", length(s), " Werte).")
