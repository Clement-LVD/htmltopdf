#' Check if engine is available
#' @return TRUE/FALSE
has_engine <- function() {
  nzchar(Sys.which("wkhtmltopdf")) ||
    nzchar(Sys.which("google-chrome")) ||
    nzchar(Sys.which("chromium"))
}

#' Install engine locally (optional)
install_engine <- function() {
  dir <- file.path(rappdirs::user_data_dir("monpackage"), "engine")
  if (!dir.exists(dir)) dir.create(dir, recursive = TRUE)

  os <- Sys.info()[["sysname"]]
  if (os == "Windows") {
    url <- "https://github.com/wkhtmltopdf/packaging/releases/download/0.12.6-1/wkhtmltox-0.12.6-1.msvc2015-win64.exe"
    dest <- file.path(dir, "wkhtmltopdf.exe")
    download.file(url, dest, mode = "wb")
    message(gettext("Binary downloaded locally: ", domain = "monpackage"), dest)
  } else {
    message(gettext("For Linux/macOS, please download a compatible static binary in ", domain = "monpackage"), dir)
  }
}

#' Get engine path
get_engine <- function() {
  bin <- Sys.which("wkhtmltopdf")
  if (!nzchar(bin)) {
    bin <- file.path(rappdirs::user_data_dir("monpackage"), "engine", "wkhtmltopdf.exe")
  }
  if (!file.exists(bin)) stop(gettext("Engine not found. Please run install_engine().", domain = "monpackage"))
  bin
}
