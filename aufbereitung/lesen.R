# Leser für die hier archivierten Messformate.
sha <- function(path) digest::digest(file = path, algo = "sha256")
cells <- function(path, range, sheet = 1, types = "text") {
  as.data.frame(readxl::read_excel(path, range = range, sheet = sheet,
    col_names = FALSE, col_types = types, .name_repair = "minimal"))
}
reflection <- function(path, sheet = 1) {
  h <- cells(path, "A1:A90", sheet)[[1L]]
  x <- cells(path, "A91:B131", sheet, "numeric")
  stopifnot(grepl("Spectralon Bez:", h[9L], fixed = TRUE), h[12L] == "Lambda 1050",
            grepl("150mm sphere / downward view", h[25L], fixed = TRUE),
            identical(h[c(80, 81, 86, 90)], c("nm", "%R", "41", "#DATA")),
            identical(x[[1L]], seq(380, 780, 10)),
            all(is.finite(x[[2L]])), all(x[[2L]] >= 0 & x[[2L]] <= 100))
  list(code = trimws(sub(".*Bez:", "", h[9L])), value = x[[2L]], header = h)
}
specbos <- function(path) {
  # Ausschließlich für diese SPC-Variante mit einem Teilscan und Float32-Werten.
  b <- readBin(path, "raw", n = file.size(path))
  stopifnot(length(b) > 2212L, identical(as.integer(b[1:4]), c(0L, 75L, 0L, 128L)),
            readBin(b[5:8], "integer", 1L, size = 4, endian = "little") == 401L,
            identical(readBin(b[9:24], "double", 2L, size = 8, endian = "little"),
                      c(380, 780)))
  fields <- strsplit(rawToChar(b[2213:length(b)]), "\r", fixed = TRUE)[[1L]]
  stopifnot(identical(fields[1:4], c("MODEL = SPECBOS", "BEGX = 380",
                                     "ENDX = 780", "NPTS = 401")))
  q <- switch(sub("^COMMENT = ", "", fields[9L]), Irradiance = "Ee", Radiance = "Le",
              stop("Unbekannte Messgröße in ", path))
  y <- readBin(b[545:2148], "double", 401L, size = 4, endian = "little")
  stopifnot(length(y) == 401L, all(is.finite(y)))
  list(quantity = q, value = y)
}
