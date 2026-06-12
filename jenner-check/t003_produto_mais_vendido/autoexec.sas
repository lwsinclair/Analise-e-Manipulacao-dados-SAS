options obs=100;

/* Mock data substituting the external cgdexcel Excel source */
data work.cgdvendas;
  infile datalines delimiter=',';
  input CodProduto $ QtdeVendida;
  datalines;
P001,10
P001,5
P001,8
P001,12
P001,7
P002,20
P002,15
P002,18
P002,25
P003,3
P003,6
P003,4
P003,9
P004,50
P004,30
P004,45
P004,60
;
run;

data work.cgdprodutos;
  infile datalines delimiter=',';
  input CodProduto $ Descricao $25.;
  datalines;
P001,Camiseta Basica
P002,Bermuda Jeans
P003,Tenis Esportivo
P004,Meia Esportiva
;
run;
