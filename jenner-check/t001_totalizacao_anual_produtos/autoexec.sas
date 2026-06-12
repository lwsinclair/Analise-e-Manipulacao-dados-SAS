options obs=100;

/* Mock data substituting the external cgdexcel Excel source */
data work.cgdvendas;
  infile datalines delimiter=',';
  input CodProduto $ DataVenda :date9. QtdeVendida PrecoUnitario;
  format DataVenda date9.;
  datalines;
P001,01JAN2020,10,25.00
P001,15MAR2020,5,25.00
P001,10JUN2020,8,25.00
P001,20DEC2020,12,25.00
P001,05FEB2021,7,25.00
P002,03JAN2020,20,15.50
P002,14APR2020,15,15.50
P002,22SEP2020,18,15.50
P002,11NOV2020,25,15.50
P003,08JAN2020,3,99.90
P003,19MAY2020,6,99.90
P003,30SEP2020,4,99.90
P003,15JAN2021,9,99.90
;
run;

data work.cgdprodutos;
  infile datalines delimiter=',';
  input CodProduto $ descricao $25.;
  datalines;
P001,Camiseta Basica
P002,Bermuda Jeans
P003,Tenis Esportivo
;
run;
