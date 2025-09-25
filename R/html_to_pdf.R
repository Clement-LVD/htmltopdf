#' Convert HTML to PDF using external engine
#' @param html character: HTML string or path to .html
#' @param outfile character: output PDF path
html_to_pdf <- function(html, outfile = "output.pdf") {
  engine <- get_engine()

  if (length(html) == 1 && !file.exists(html)) {
    tmp <- tempfile(fileext = ".html")
    writeLines(html, tmp, useBytes = TRUE)
    html <- tmp
  }

  args <- c(html, outfile)
  res <- system2(engine, args)
  if (res != 0) stop(gettext("Conversion failed.", domain = "monpackage"))

  invisible(outfile)
}
