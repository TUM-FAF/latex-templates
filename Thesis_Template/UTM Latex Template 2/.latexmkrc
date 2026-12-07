# Build with XeLaTeX (real Times New Roman / Courier New) and shell escape (minted)
$pdf_mode = 5;
$xelatex = 'xelatex -shell-escape -synctex=1 -interaction=nonstopmode %O %S';
