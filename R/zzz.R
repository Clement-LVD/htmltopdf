.onLoad <- function(libname, pkgname) {
  # définir langue par défaut = anglais
  locale <- Sys.getlocale("LC_MESSAGES")
  if (is.na(locale) || locale == "") locale <- "en"
  lang <- substr(locale, 1, 2)

  mo_path <- system.file("po", paste0(lang, ".mo"), package = pkgname)
  if (!file.exists(mo_path)) {
    # fallback à anglais
    mo_path <- system.file("po", "en.mo", package = pkgname)
  }
  if (file.exists(mo_path)) tools::gettext_setup(domain = pkgname, mo = mo_path)
}
