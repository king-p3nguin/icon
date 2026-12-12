# Running `latexmk` builds a PDF from each *.tex file, then converts it to PNG.

$pdf_mode = 1;    # pdfLaTeX
$pdflatex = 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';

# Resolution of the PNG, in dpi
$png_dpi = 600;

# Runs after a successful build (%D = generated PDF, %Y = output directory, %R = base name).
$success_cmd = "pdftocairo -png -singlefile -r $png_dpi %D %Y%R";

# Make `latexmk -C` remove the PNG as well
$clean_full_ext = 'png';
