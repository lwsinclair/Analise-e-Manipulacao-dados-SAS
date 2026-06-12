/*
Programa:ProdutoMaisVendido.sas
Autor: Juan Ormelli de Medeiros
Data:12/03/2021
Versao:1.00

Descricao:Programa para filtrar o Produto mais vendido, nas tabelas de carga de dados

*/

proc sort data=work.cgdprodutos;
  by CodProduto;
run;

proc sort data=work.cgdvendas;
  by CodProduto;
run;

data AnaliseEx7;
  merge work.cgdvendas (in=a)
    work.cgdprodutos (in=b);
  by CodProduto;
  if a=b;
  keep Descricao CodProduto QtdeVendida;
run;

data ProdutoMaisVendido;
  set work.analiseex7;
  by CodProduto;

  if first.CodProduto then
    SomaDeVendas=qtdevendida;
  else SomaDeVendas+qtdevendida;

  if last.CodProduto;
  keep CodProduto Descricao SomaDeVendas;
run;

proc sort data=work.produtomaisvendido;
  by descending SomaDeVendas;
run;

title "Produto Mais Vendido";
proc print data=work.produtomaisvendido (obs=1);
run;
