library(htmltopdf)

# Exemple de HTML simple
html_content <- '
<!DOCTYPE html>
<html>
<head>
<title>Test PDF</title>
<style>
  h1 { color: blue; text-align: center; }
  p { font-size: 14px; }
</style>
</head>
<body>
  <h1>Bonjour PDF</h1>
  <p>Ceci est un test de génération PDF via monpackage.</p>
</body>
</html>
'

# Nom du fichier PDF de sortie
outfile <- "test_output.pdf"

# Génération du PDF
# Si le moteur est absent, tu seras guidé par le message
html_to_pdf(html_content, outfile)

# Vérifie le fichier
if (file.exists(outfile)) {
  message("PDF généré avec succès : ", normalizePath(outfile))
} else {
  message("Le PDF n'a pas été généré. Vérifie que le moteur est installé.")
}
