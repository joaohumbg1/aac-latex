# Compila sempre com LuaLaTeX
$pdf_mode = 4;

# Copia o PDF para o nome definido em \outputname{...} no main.tex
my $outname;
if (open(my $fh, '<:encoding(UTF-8)', 'main.tex')) {
    while (<$fh>) {
        next if /^\s*%/;
        if (/\\outputname\{([^}]+)\}/) { $outname = $1; last; }
    }
    close $fh;
}
if ($outname) {
    $lualatex = "lualatex %O %S && cp %D \"$outname.pdf\"";
}
