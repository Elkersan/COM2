*** CASO 1 ECONOMETRIA***
**Para corregir mis tablas tengo que ocupar comando 
**Siempre que me da años ocupo el comando de tiempo 

**R2 o coeficiente de determinación: Mide la proporción de la variación total en la variable dependiente que es explicada por el modelo. En este caso, el modelo explica aproximadamente el ……% de la variabilidad de la variable dependiente.


**R2 Ajustado : es lo mismo que el r2 pero deja aun lado las variables que no son significativas en mi regresión , cuando pongo variables que no sean significativas mi r2 ajustado disminuye 
**Probabilidad de f es el coeficiente de correlación, mide el grado de correlación de las variables dependientes e independientes del modelo , menos 0.05
*[95% Conf. Interval] o intervalo de confianza: valor del parámetro que mis variables deben estar , me indica que valores tomar del coef que es el coeficiente 

**T: es el t calculado, cuando el t calculado es mayor al t critico la variable independiente es significativa para el modelo


**P>|t| . este mide la significancia de cada variable para explicar la variable dependiente
*Sesgo en los errores : 



***Interpretación 
***Por cada aumento de un año en la educación , el salario se aumenta en 0,43 dólares 
***Explique cuál es el primer paso que debe realizar con los datos facilitados, (que estadísticas se rescataría en un primer acercamiento a la base), explique de manera técnica. Aquí explico los datos de mi regresión 

*destring Salario, replace
*** ACOMODAR LA TABLA 


***Indique cual es el salario por hora en el que se encuentran más mujeres, explique qué características tiene dicha población.

*gen DUM = (female == 1 & Salario >= 4.952727)
*** busco cual es la media del salario 

*sum

*    Variable |        Obs        Mean    Std. Dev.       Min        Max
*-------------+---------------------------------------------------------
*     Salario |         55    4.952727    2.288931        2.5         13
*        educ |         55    12.27273    2.850955          4         18
*       exper |         55    19.98182    15.31217          1         49
*      tenure |         55         3.8    4.816638          0         18
*      female |         55    .5272727    .5038572          0          1
*-------------+---------------------------------------------------------
*         DUM |         55    .1272727      .33635          0          1
**La media de DUM es 0.1273, lo que indica que solo el 12.7% de la muestra son mujeres con un salario mayor o igual a 4.95. Esto sugiere que la mayoría de las mujeres tienen salarios por debajo del salario promedio .

* tabulate Salario if female == 1

*    Salario |      Freq.     Percent        Cum.
*------------+-----------------------------------
*        2.5 |          1        3.45        3.45
*        2.9 |          3       10.34       13.79
*          3 |          6       20.69       34.48
*        3.2 |          1        3.45       37.93
*        3.3 |          2        6.90       44.83
*        3.5 |          1        3.45       48.28
*        3.6 |          1        3.45       51.72
*        3.8 |          1        3.45       55.17
*          4 |          1        3.45       58.62
*        4.1 |          1        3.45       62.07
*        4.3 |          1        3.45       65.52
*        4.5 |          1        3.45       68.97
*        4.6 |          1        3.45       72.41
*        4.8 |          1        3.45       75.86
*        6.2 |          2        6.90       82.76
*        6.8 |          1        3.45       86.21
*          7 |          1        3.45       89.66
*        7.1 |          1        3.45       93.10
*        7.6 |          1        3.45       96.55
*        9.4 |          1        3.45      100.00
*------------+-----------------------------------
*      Total |         29      100.00

*** el salario en donde mayor numero de mujeres se encuentran es de 3 dolares por hora 


****Realice la regresión planteada en el enunciado del caso y explique si existe sesgo en los errores.

*reg Salario educ exper tenure female

*      Source |       SS           df       MS      Number of obs   =        55
*-------------+----------------------------------   F(4, 50)        =      6.29
*       Model |   94.725115         4  23.6812788   Prob > F        =    0.0004
*    Residual |  188.191976        50  3.76383952   R-squared       =    0.3348
*-------------+----------------------------------   Adj R-squared   =    0.2816
*       Total |  282.917091        54  5.23920539   Root MSE        =    1.9401

*------------------------------------------------------------------------------
*     Salario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |    .437744   .1022904     4.28   0.000     .2322877    .6432003
*       exper |   .0452713   .0200878     2.25   0.029     .0049237    .0856189
*      tenure |   .0393109   .0593227     0.66   0.511    -.0798423    .1584641
*      female |  -1.755298   .5462468    -3.21   0.002    -2.852467    -.658129
*       _cons |  -.5480489   1.446521    -0.38   0.706    -3.453472    2.357374
*------------------------------------------------------------------------------
**** explico r2 p > ajustado de que no son significativas 

*******Tomando en cuenta el tamaño y naturaleza de los datos realice el análisis de normalidad del modelo, utilizando la prueba correspondiente.

* predict error, resid
 *** creo la variable error 
* sktest error

*                    Skewness/Kurtosis tests for Normality
*                                                          ------ joint ------
*    Variable |        Obs  Pr(Skewness)  Pr(Kurtosis) adj chi2(2)   Prob>chi2
*-------------+---------------------------------------------------------------
*       error |         55     0.0098        0.1197        7.97         0.0186
**** para que exista normalidad debe ser chi2 mayor a 0.05 


***Verifique la existencia de multicolinealidad.

* Variable |       VIF       1/VIF  
*-------------+----------------------
*       exper |      1.36    0.736711
*        educ |      1.22    0.819571
*      tenure |      1.17    0.853704
*      female |      1.09    0.920120
*-------------+----------------------
*    Mean VIF |      1.21


***no existe multicolinealidad , saber la interpretacion

***Realice la interpretación Ceteris Paribus de los estimadores.****
*-----------------------------------------------------------------------------
*     Salario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |    .437744   .1022904     4.28   0.000     .2322877    .6432003
*       exper |   .0452713   .0200878     2.25   0.029     .0049237    .0856189
*      tenure |   .0393109   .0593227     0.66   0.511    -.0798423    .1584641
*      female |  -1.755298   .5462468    -3.21   0.002    -2.852467    -.658129
*       _cons |  -.5480489   1.446521    -0.38   0.706    -3.453472    2.357374
*------------------------------------------------------------------------------
** analiso basado en los coef , verificar si existe log para interpretacion 



***Del modelo generado, estime las elasticidades de las variables que lo permita y explique que sucede con los estimadores.

*+++ cro variables logaritmicas 
* gen lnSalario = log(Salario)

*. gen lneduc = log(educ)

*. gen lnexper = log(exper)

*. gen lntenure = log(tenure)
*(18 missing values generated)

*. reg lnSalario lneduc lnexper lntenure

*      Source |       SS           df       MS      Number of obs   =        37
*-------------+----------------------------------   F(3, 33)        =      1.97
*       Model |  .752036584         3  .250678861   Prob > F        =    0.1378
*    Residual |  4.20089063        33  .127299716   R-squared       =    0.1518
*-------------+----------------------------------   Adj R-squared   =    0.0747
*       Total |  4.95292721        36  .137581311   Root MSE        =    .35679

*------------------------------------------------------------------------------
*   lnSalario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*      lneduc |   .4259281   .2137964     1.99   0.055    -.0090438    .8609001
*     lnexper |   .0411866   .0625937     0.66   0.515    -.0861612    .1685344
*    lntenure |   .0866401   .0757012     1.14   0.261    -.0673751    .2406553
*       _cons |   .2863897   .5878998     0.49   0.629    -.9097015    1.482481
*------------------------------------------------------------------------------

**************************************************************************** CASO 2 **************************************************************



* import excel "C:\Users\USER\OneDrive\Titulacion II\Caso 2 econometria base.xlsx", sheet("Hoja1") firstrow
*(6 vars, 55 obs)

*. edit

*. destring Salario, re import excel "C:\Users\USER\OneDrive\Titulacion II\Caso 2 econometria base.xlsx", sheet("Hoja1") firstrow
*(6 vars, 55 obs)   

*. edit

*. destring Salario, replace
*Salario: all characters numeric; replaced as double

. 
**** acomoda la table 

*** se debe considerar para la regresion el logaritmo en la variable dependiente 
*reg lnsalario educ exper tenure female married

*      Source |       SS           df       MS      Number of obs   =        55
*-------------+----------------------------------   F(5, 49)        =      5.52
*       Model |  3.09643829         5  .619287658   Prob > F        =    0.0004
*    Residual |   5.4933673        49  .112109537   R-squared       =    0.3605
*-------------+----------------------------------   Adj R-squared   =    0.2952
*       Total |  8.58980559        54  .159070474   Root MSE        =    .33483

*------------------------------------------------------------------------------
*   lnsalario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |   .0771442   .0183416     4.21   0.000     .0402854    .1140031
*       exper |   .0085881   .0037577     2.29   0.027     .0010368    .0161395
*      tenure |    .009809   .0102957     0.95   0.345     -.010881    .0304989
*      female |  -.3280163   .1024734    -3.20   0.002    -.5339443   -.1220883
*     married |  -.0151958   .1086597    -0.14   0.889    -.2335556    .2031641
*       _cons |   .5416303   .2497168     2.17   0.035     .0398056    1.043455
*------------------------------------------------------------------------------


****Verifica que el modelo solicitado en el enunciado cumple con los supuestos de regresión lineal, el modelo a prueba debe ser log-nivel.

** multicolinealidad
*vif

*    Variable |       VIF       1/VIF  
*-------------+----------------------
*       exper |      1.59    0.627099
*     married |      1.37    0.731425
*        educ |      1.32    0.759264
*      female |      1.28    0.778774
*      tenure |      1.18    0.844208
*-------------+----------------------
*    Mean VIF |      1.35

****heterocedasticidad 
*estat hettest

*Breusch-Pagan / Cook-Weisberg test for heteroskedasticity 
*         Ho: Constant variance
*         Variables: fitted values of lnsalario

*         chi2(1)      =     5.44
*         Prob > chi2  =   0.0197
*mayor a 0.05 homcedasticidad y si es menor heterocedasticidad



***Normalidad 
** creo la variable error 
*predict error, resid

* sktest error

*.  sktest error

*                    Skewness/Kurtosis tests for Normality
                                                          ------ joint ------
*    Variable |        Obs  Pr(Skewness)  Pr(Kurtosis) adj chi2(2)   Prob>chi2
*-------------+---------------------------------------------------------------
*       error |         55     0.2908        0.9740        1.16         0.5598

***si existe normalidad 





 **** autocorrelacion 
 *** siempre se la hace cuando tengo mis variables en tiempo
 
 ***Indique cual es el promedio de salario que gana una mujer casada 
 
*gen DUM = (female == 1 & married == 1)

*** creo la variable dummy en donde me inique las mujeres casadas 

. 
*end of do-file

*.  tabulate Salario if DUM == 1

*    Salario |      Freq.     Percent        Cum.
*------------+-----------------------------------
*        2.9 |          1        7.14        7.14
*          3 |          3       21.43       28.57
*        3.3 |          2       14.29       42.86
*          4 |          1        7.14       50.00
*        4.1 |          1        7.14       57.14
*        4.5 |          1        7.14       64.29
*        4.8 |          1        7.14       71.43
*        6.2 |          1        7.14       78.57
*        6.8 |          1        7.14       85.71*
*          7 |          1        7.14       92.86
*        9.4 |          1        7.14      100.00
*------------+-----------------------------------
*      Total |         14      100.00

	  
	  
	  *** indico el promedio del salario de las mujeres casadas 
*. prom DUM
*command prom is unrecognized
*r(199);

*. summarize DUM

*    Variable |        Obs        Mean    Std. Dev.       Min        Max
*-------------+---------------------------------------------------------
*         DUM |         55    .2545455    .4396203          0          1

*. sum

*    Variable |        Obs        Mean    Std. Dev.       Min        Max
*-------------+---------------------------------------------------------
*     Salario |         55    4.952727    2.288931        2.5         13
*        educ |         55    12.27273    2.850955          4         18
*       exper |         55    19.98182    15.31217          1         49
*      tenure |         55         3.8    4.816638          0         18
*      female |         55    .5272727    .5038572          0          1
*-------------+---------------------------------------------------------
*     married |         55    .6181818    .4903101          0          1
*   lnsalario |         55    1.514933    .3988364   .9162908   2.564949
*       error |         55    1.12e-09    .3189499  -.6087696   .7647455
*         DUM |         55    .2545455    .4396203          0          1


***Indique cual es el promedio de salario que gana una mujer casada respuesta 4 



****Demuestre el caso particular, que sucede si una persona se encuentra bajo la media de años de experiencia, que sucede con el salario.

* gen DUM = (exper < 19.98182)
*variable DUM already defined
*r(110);


** genero la dummy considerando el promedio de salario de la experiencia 
*. gen DUM2 = (exper < 19.98182)

*. tabulate Salario if DUM2 == 1

*    Salario |      Freq.     Percent        Cum.
*------------+-----------------------------------
*        2.5 |          1        3.45        3.45
*        2.9 |          1        3.45        6.90
*          3 |          5       17.24       24.14
*        3.1 |          1        3.45       27.59
*        3.2 |          1        3.45       31.03
*        3.3 |          1        3.45       34.48
*        3.5 |          3       10.34       44.83
*        3.8 |          1        3.45       48.28
*        4.1 |          1        3.45       51.72
*        4.3 |          1        3.45       55.17
*        4.4 |          1        3.45       58.62
*        4.6 |          2        6.90       65.52
*        4.7 |          1        3.45       68.97
*          5 |          1        3.45       72.41
*        5.3 |          1        3.45       75.86
*        6.2 |          1        3.45       79.31
*        6.3 |          1        3.45       82.76
*        6.8 |          2        6.90       89.66
*        7.1 |          1        3.45       93.10
*        8.8 |          1        3.45       96.55
 *        12 |          1        3.45      100.00
*------------+-----------------------------------
*      Total |         29      100.00



** analiso la tabla en donde veo en donde gana mas 



                                                              ************************************************** CASO 3 ***********************************
															  
* destring Salario, replace
*Salario: all characters numeric; replaced as double

*. gen lnSalario = log(Salario)
*** logaritmo por que asi pide
*. reg lnSalario educ exper tenure female married

      Source |       SS           df       MS      Number of obs   =        55
-------------+----------------------------------   F(5, 49)        =      5.52
       Model |  3.09643829         5  .619287658   Prob > F        =    0.0004
    Residual |   5.4933673        49  .112109537   R-squared       =    0.3605
-------------+----------------------------------   Adj R-squared   =    0.2952
       Total |  8.58980559        54  .159070474   Root MSE        =    .33483

------------------------------------------------------------------------------
   lnSalario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
-------------+----------------------------------------------------------------
        educ |   .0771442   .0183416     4.21   0.000     .0402854    .1140031
       exper |   .0085881   .0037577     2.29   0.027     .0010368    .0161395
      tenure |    .009809   .0102957     0.95   0.345     -.010881    .0304989
      female |  -.3280163   .1024734    -3.20   0.002    -.5339443   -.1220883
     married |  -.0151958   .1086597    -0.14   0.889    -.2335556    .2031641
       _cons |   .5416303   .2497168     2.17   0.035     .0398056    1.043455
------------------------------------------------------------------------------


****Verificar que el modelo solicitado en el enunciado cumple con los supuestos de regresión lineal, el modelo de prueba debe ser log-nivel.

** MULTICOLINEALIDAD 
. vif

    Variable |       VIF       1/VIF  
-------------+----------------------
       exper |      1.59    0.627099
     married |      1.37    0.731425
        educ |      1.32    0.759264
      female |      1.28    0.778774
      tenure |      1.18    0.844208
-------------+----------------------
    Mean VIF |      1.35

****heterocedasticidad 
estat hettest
 estat hettest

Breusch-Pagan / Cook-Weisberg test for heteroskedasticity 
         Ho: Constant variance
         Variables: fitted values of lnSalario

         chi2(1)      =     5.44
         Prob > chi2  =   0.0197
		 
***el modelo es heterocedastico 

***Normalidad 
** creo la variable error 
predict error, resid

 sktest error
 
 
 .  sktest error

                    Skewness/Kurtosis tests for Normality
                                                          ------ joint ------
    Variable |        Obs  Pr(Skewness)  Pr(Kurtosis) adj chi2(2)   Prob>chi2
-------------+---------------------------------------------------------------
       error |         55     0.2908        0.9740        1.16         0.5598

* el modelo es normal 


**** Explique que sucede con las personas que tienen 12 años de educación. 

 reg lnSalario Dummy exper tenure female married

      Source |       SS           df       MS      Number of obs   =        55
-------------+----------------------------------   F(5, 49)        =      1.48
       Model |  1.12432035         5  .224864069   Prob > F        =    0.2148
    Residual |  7.46548524        49  .152356842   R-squared       =    0.1309
-------------+----------------------------------   Adj R-squared   =    0.0422
       Total |  8.58980559        54  .159070474   Root MSE        =    .39033

------------------------------------------------------------------------------
   lnSalario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
-------------+----------------------------------------------------------------
       Dummy |   .0321028   .1188442     0.27   0.788    -.2067237    .2709292
       exper |   .0015677    .004105     0.38   0.704    -.0066816     .009817
      tenure |   .0064279   .0119659     0.54   0.594    -.0176184    .0304743
      female |   -.208777   .1152089    -1.81   0.076    -.4402979     .022744
     married |   .1131415   .1229876     0.92   0.362    -.1340114    .3602943
       _cons |   1.488815   .1242492    11.98   0.000     1.239127    1.738503
------------------------------------------------------------------------------
por cada aumento de un año de experiencia en las personas con 12 educacion el salario aumenta en un 3% 


***Genere un modelo de variable dependiente binaria en el que el grupo de control posee un ingreso superior a la media.

 gen dummy2 = (Salario > 4.952727) 
 genero la dummy considerando el promedio de salario utilizado sum ahi me salen os promedios de todos 

. reg dummy2 educ exper tenure female married

      Source |       SS           df       MS      Number of obs   =        55
-------------+----------------------------------   F(5, 49)        =      1.96
       Model |  2.02008375         5   .40401675   Prob > F        =    0.1010
    Residual |  10.0890072        49  .205898105   R-squared       =    0.1668
-------------+----------------------------------   Adj R-squared   =    0.0818
       Total |  12.1090909        54  .224242424   Root MSE        =    .45376

------------------------------------------------------------------------------
      dummy2 |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
-------------+----------------------------------------------------------------
        educ |   .0655604   .0248566     2.64   0.011     .0156091    .1155117
       exper |   .0066815   .0050924     1.31   0.196    -.0035521    .0169151
      tenure |   .0052677   .0139528     0.38   0.707    -.0227714    .0333069
      female |  -.2644137   .1388724    -1.90   0.063    -.5434882    .0146609
     married |   -.023787   .1472561    -0.16   0.872    -.3197093    .2721353
       _cons |  -.4767345   .3384174    -1.41   0.165     -1.15681    .2033406
------------------------------------------------------------------------------

**Del modelo generado en el inciso anterior explique que sucede con el intercepto, tiene una interpretación útil.
** duSalario = B0 + B1(educ) + B2(exper) + B3(tenure) - B4(female) - B5(married) + u **
 **Mientras todas las variables permanezcan constantes, duSalario tomara un valor de -0,4767**
 
**¿Qué sucede con el intercepto?**
**podemos decir que el 53% de las personas poseen ingresos menores a la media**

****Mediante un gráfico demuestre la distribución y explique de manera técnica.

 histogram dummy2
(bin=7, start=0, width=.14285714)
** analisar el grafico** 


**************** CASO 4 ********************************************

******a)Realizar una regresión por Mínimos Cuadrados Ordinarios y determinar el Coeficiente de determinación. Interprete una variable significativa al modelo.

*format %ty Nro
*
*. tsset Nro
*        time variable:  Nro, 1 to 70
*                delta:  1 year

* reg Horas educ kidslt6 nwifeinc exper

*      Source |       SS           df       MS      Number of obs   =        70
*-------------+----------------------------------   F(4, 65)        =      2.16
*       Model |     5540144         4     1385036   Prob > F        =    0.0835
*    Residual |  41697961.4        65  641507.099   R-squared       =    0.1173
*-------------+----------------------------------   Adj R-squared   =    0.0630
*       Total |  47238105.4        69  684610.224   Root MSE        =    800.94

*------------------------------------------------------------------------------
*       Horas |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |   15.62135   48.59351     0.32   0.749    -81.42658    112.6693
*     kidslt6 |  -2.734059   319.3036    -0.01   0.993    -640.4274    634.9593
*    nwifeinc |   .0008398   .0043147     0.19   0.846    -.0077772    .0094569
*       exper |   30.61407   11.12524     2.75   0.008     8.395437    52.83271
*       _cons |   755.1303   624.4908     1.21   0.231     -492.064    2002.325
*------------------------------------------------------------------------------
***la variable con mayor significacioa ya que su valor es superior a 0.05 es la experiencia , podemos decir que un aumento de un año en la experiencia incrementan en 30 horas de trabajo 




******b)Mediante la utilización del Factor Inflacionario de la Varianza (VIF, por sus siglas en inglés), determinar si existe multicolinealidad entre las variables independientes e Interprete.


 vif

    Variable |       VIF       1/VIF  
-------------+----------------------
     kidslt6 |      1.13    0.887994
       exper |      1.12    0.895368
        educ |      1.10    0.911433
    nwifeinc |      1.09    0.919824
-------------+----------------------
    Mean VIF |      1.11
  
 *** de manera global podemos decir que no existe multicolinealidad
 
 
******c)Determinar mediante la prueba correspondiente si existe o no autocorrelación. Interprete.
* estat dwatson

*Durbin-Watson d-statistic(  5,    70) =  1.983288
  
** no hay autoorelacion por que el valor es mayor esta entre 1.58 y 2.25


**********************************************CASO 5 
* format %ty Nro

*. tsset Nro
*        time variable:  Nro, 1 to 0753
*                delta:  1 year

*. reg salario educ edad exper2

*      Source |       SS           df       MS      Number of obs   =       753
*-------------+----------------------------------   F(3, 749)       =     42.32
*       Model |  5.9961e+10         3  1.9987e+10   Prob > F        =    0.0000
*    Residual |  3.5375e+11       749   472295665   R-squared       =    0.1449
*-------------+----------------------------------   Adj R-squared   =    0.1415
*       Total |  4.1371e+11       752   550146396   Root MSE        =     21732

*------------------------------------------------------------------------------
*     salario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |   2564.123   351.1064     7.30   0.000     1874.853    3253.392
*        edad |  -381.0417   107.2032    -3.55   0.000    -591.4961   -170.5873
*      exper2 |   27.07091   3.442599     7.86   0.000     20.31262     33.8292
*       _cons |  -3228.073    6584.42    -0.49   0.624    -16154.19     9698.04
*------------------------------------------------------------------------------
***explicamos que r2 no explica de manera global pero si de manera indendiente 

*****a)En el caso de diseñar un modelo econométrico, determinar cuál sería la variable explicada y cuáles serían las variables explicativas.
***explicar mi ecuacion bien 

*b)Realizar una regresión por Mínimos Cuadrados Ordinarios y determinar cuál resultado es mejor, si usar como variable dependiente al salario ó al logaritmo del salario.

*salario sin logaritmo 
*. reg salario educ edad exper2

*      Source |       SS           df       MS      Number of obs   =       753
*-------------+----------------------------------   F(3, 749)       =     42.32
*       Model |  5.9961e+10         3  1.9987e+10   Prob > F        =    0.0000
*    Residual |  3.5375e+11       749   472295665   R-squared       =    0.1449
*-------------+----------------------------------   Adj R-squared   =    0.1415
*       Total |  4.1371e+11       752   550146396   Root MSE        =     21732

*------------------------------------------------------------------------------
*     salario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |   2564.123   351.1064     7.30   0.000     1874.853    3253.392
*        edad |  -381.0417   107.2032    -3.55   0.000    -591.4961   -170.5873
*      exper2 |   27.07091   3.442599     7.86   0.000     20.31262     33.8292
*       _cons |  -3228.073    6584.42    -0.49   0.624    -16154.19     9698.04
*------------------------------------------------------------------------------
 *** . reg lnsalario educ edad exper2

*      Source |       SS           df       MS      Number of obs   =       428
*-------------+----------------------------------   F(3, 424)       =      3.08
*       Model |  125.884294         3  41.9614314   Prob > F        =    0.0274
*    Residual |   5779.5729       424  13.6310682   R-squared       =    0.0213
*-------------+----------------------------------   Adj R-squared   =    0.0144
*       Total |   5905.4572       427  13.8301105   Root MSE        =     3.692

*------------------------------------------------------------------------------
*   lnsalario |      Coef.   Std. Err.      t    P>|t|     [95% Conf. Interval]
*-------------+----------------------------------------------------------------
*        educ |    .124425   .0782904     1.59   0.113    -.0294606    .2783106
*        edad |  -.0481753   .0268666    -1.79   0.074    -.1009836     .004633
*      exper2 |   .0019297   .0007676     2.51   0.012     .0004209    .0034385
*       _cons |   8.576115   1.484938     5.78   0.000     5.657358    11.49487
*------------------------------------------------------------------------------
***ninguna de mis variables son significacioa



*pwcorr lnsalario educ edad exper2

*             | lnsala~o     educ     edad   exper2
*-------------+------------------------------------
*   lnsalario |   1.0000 
*        educ |   0.0767   1.0000 
*        edad |  -0.0330  -0.1202   1.0000 
*      exper2 |   0.0867   0.0241   0.3803   1.0000 
** los valores debe estar entre menos  1y 1 
**analisis de correlacion entre las variables 