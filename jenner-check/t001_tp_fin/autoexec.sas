/* cap input rows for the captured run */
options obs=100;
libname FINANCE ".";
/* small simulated price series standing in for the course's Cac40 / Bouygues data */
data finance.cisse;
  retain cac40 4000 bouygues 30 seed1 12345 seed2 6789 h1 0.0001 h2 0.0002 e1 0 e2 0;
  do i=1 to 100;
    date = '02JAN2020'd + i;
    z1 = rannor(seed1);
    z2 = rannor(seed2);
    h1 = 0.00002 + 0.15*e1**2 + 0.8*h1;
    e1 = sqrt(h1)*z1;
    h2 = 0.00004 + 0.12*e2**2 + 0.8*h2;
    e2 = sqrt(h2)*(0.5*z1 + 0.87*z2);
    cac40 = cac40*exp(e1);
    bouygues = bouygues*exp(0.8*e1 + e2);
    output;
  end;
  format date date9.;
  keep date cac40 bouygues;
run;
