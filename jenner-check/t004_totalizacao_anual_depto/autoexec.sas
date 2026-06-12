options obs=100;

/* Mock data substituting the external cgdexcel Excel source */
data work.cgdvendas;
  infile datalines delimiter=',';
  input CodProduto $;
  datalines;
P001
P001
P002
P002
P003
P003
P004
P004
P005
P005
;
run;

data work.cgdprodutos;
  infile datalines delimiter=',';
  input CodProduto $ CodDepto $ DataVenda :date9. QtdeVendida PrecoUnitario;
  format DataVenda date9.;
  datalines;
P001,D01,01JAN2020,10,25.00
P001,D01,15MAR2020,8,25.00
P001,D01,20DEC2020,12,25.00
P001,D01,05FEB2021,7,25.00
P002,D01,03JAN2020,20,15.50
P002,D01,14APR2020,15,15.50
P002,D01,22SEP2020,18,15.50
P003,D02,08JAN2020,3,99.90
P003,D02,19MAY2020,6,99.90
P003,D02,30SEP2020,4,99.90
P003,D02,15JAN2021,9,99.90
P004,D02,10FEB2020,50,5.00
P004,D02,15JUL2020,45,5.00
P004,D02,20NOV2020,60,5.00
P005,D03,01APR2020,100,2.50
P005,D03,01OCT2020,80,2.50
P005,D03,01MAR2021,120,2.50
;
run;

data work.cgddeptos;
  infile datalines delimiter=',';
  input CodDepto $ descricao $20.;
  datalines;
D01,Vestuario
D02,Calcados e Acess.
D03,Promocional
;
run;
