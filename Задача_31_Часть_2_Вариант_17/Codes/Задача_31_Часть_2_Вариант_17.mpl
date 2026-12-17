
restart;  with(plots):  Digits coloneq 15:    #

   ---------- константы задачи 31 ----------  tau coloneq sqrt(41

  /21):  TT  coloneq evalf(7/2 + 4*tau):  aa  coloneq evalf((14 +

   3*tau)/4):  bb  coloneq evalf(3*tau):  cc  coloneq evalf(tau/4

  ):    x1a  coloneq evalf(uminus02 + 7*aa uminus0 aa^2):  x1ab 

  coloneq evalf(x1a + (7 uminus0 2*aa)*bb):    u  coloneq t srarr

   piecewise(t < aa, uminus02, t < aa+bb, 0, 6):  x2 coloneq t 

  srarr piecewise(t < aa, 7uminus02*t, t < aa+bb, 7uminus02*aa,  

                       7uminus02*aa + 6*(tuminus0aauminus0bb)):  

  x1 coloneq t srarr piecewise(t < aa, uminus02+7*tuminus0t^2,   

                      t < aa+bb, x1a + (7uminus02*aa)*(tuminus0aa

  ),                       x1ab + (7uminus02*aa)*(tuminus0aa

  uminus0bb) + 3*(tuminus0aauminus0bb)^2):  p2 coloneq t srarr 

  uminus01 + (2/bb)*(tuminus0aa):    #

   ---------- статические фоны (одиночные display, без Array) 

   ----------  baseU coloneq display([    plot([[0,uminus02],[aa,

  uminus02]], color=blue, thickness=3),    plot([[aa,0],[aa+bb,0]

  ], color=blue, thickness=3),    plot([[aa+bb,6],[TT,6]], color=

  blue, thickness=3),    plot([[aa,uminus03],[aa,7]], color=gray,

   linestyle=dash),    plot([[aa+bb,uminus03],[aa+bb,7]], color=

  gray, linestyle=dash),    textplot([[aa/2,5.2,"u=-2"],[aa+bb/2,

  1.2,"u=0"],[aa+bb+cc/2,6.2,"u=6"]],             font=[TIMES,

  ROMAN,14])  ], axes=boxed, labels=["t","u"], view=[0..TT,

  uminus03..8],     gridlines=true, size=[600,400], title=

  "Control u(t)"):    baseX coloneq display([    plot(x1(t), t=0

  ..TT, color=red, thickness=3),    plot(x2(t), t=0..TT, color=

  green, thickness=3),    plot([[aa,uminus06],[aa,12]], color=

  gray, linestyle=dash),    plot([[aa+bb,uminus06],[aa+bb,12]], 

  color=gray, linestyle=dash),    textplot([[TT*0.10,10,"x1(t)"]]

  , color=red, font=[TIMES,ROMAN,14]),    textplot([[TT*0.58,5.5,

  "x2(t)"]], color=green, font=[TIMES,ROMAN,14])  ], axes=boxed, 

  labels=["t","x"], view=[0..TT,uminus06..12],     gridlines=true

  , size=[600,400], title="States x1(t), x2(t)"):    basePh 

  coloneq display([    plot([x1(t),x2(t),t=0..TT], color=gray, 

  linestyle=dash, thickness=1),    pointplot([[uminus02,7],[x1(aa

  ),x2(aa)],[x1(aa+bb),x2(aa+bb)],[0,0]],              symbol=

  solidcircle, symbolsize=10, color=black),    textplot([[uminus0

  2,7.5,"start"],[0.4,0.4,"end"]], font=[TIMES,ROMAN,12])  ], 

  axes=boxed, labels=["x1","x2"], view=[uminus04..12,uminus06..10

  ],     scaling=constrained, gridlines=true, size=[600,400],    

   title="Phase portrait"):    baseP coloneq display([    plot(p2

  (t), t=0..TT, color=purple, thickness=3),    plot([[0,uminus01]

  ,[TT,uminus01]], color=gray, linestyle=dash),    plot([[0,1],[

  TT,1]], color=gray, linestyle=dash),    plot([[aa,uminus04],[aa

  ,2.5]], color=gray, linestyle=dash),    plot([[aa+bb,uminus04],

  [aa+bb,2.5]], color=gray, linestyle=dash),    textplot([[TT*

  0.05,1.35,"p2=1"],[TT*0.05,uminus01.45,"p2=-1"]], font=[TIMES,

  ROMAN,12])  ], axes=boxed, labels=["t","p2"], view=[0..TT,

  uminus04..2.5],     gridlines=true, size=[600,400], title=

  "Switching function p2(t)"):    #

   ---------- покадровые функции (одиночные display) ----------  

  makeU coloneq proc(tt)    display([baseU,      plot([[tt,

  uminus03],[tt,7]], color=red, linestyle=dash),      pointplot(

  [[tt,u(tt)]], symbol=solidcircle, symbolsize=14, color=red),   

     textplot([[tt+0.15,u(tt)+0.5,cat("t=",sprintf("%.2f",tt))]],

                 font=[TIMES,ROMAN,12])]);  end proc:    makeX 

  coloneq proc(tt)    display([baseX,      plot([[tt,uminus06],[

  tt,12]], color=gray, linestyle=dash),      pointplot([[tt,x1(tt

  )]], symbol=solidcircle, symbolsize=14, color=red),      

  pointplot([[tt,x2(tt)]], symbol=solidcircle, symbolsize=14, 

  color=green),      textplot([[tt+0.15,11,cat("t=",sprintf(

  "%.2f",tt))]],               font=[TIMES,ROMAN,12])]);  end 

  proc:    makePh coloneq proc(tt)    local tr;    if tt > 0 then

        tr coloneq plot([x1(s),x2(s),s=0..tt], color=blue, 

  thickness=3);    else      tr coloneq pointplot([[uminus02,7]],

   symbol=solidcircle, symbolsize=10, color=blue);    end if;    

  display([basePh, tr,      pointplot([[x1(tt),x2(tt)]], symbol=

  solidcircle, symbolsize=16, color=red),      textplot([[x1(tt)+

  0.3,x2(tt)+0.5,cat("t=",sprintf("%.2f",tt))]],               

  font=[TIMES,ROMAN,14])]);  end proc:    makeP coloneq proc(tt) 

     display([baseP,      plot([[tt,uminus04],[tt,2.5]], color=

  red, linestyle=dash),      pointplot([[tt,p2(tt)]], symbol=

  solidcircle, symbolsize=14, color=red),      textplot([[tt+0.15

  ,p2(tt)+0.3,cat("t=",sprintf("%.2f",tt))]],               font=

  [TIMES,ROMAN,12])]);  end proc:    #

   ---------- 4 анимации ПОДРЯД ----------  N coloneq 120:  tvals

   coloneq [seq(evalf(TT*k/N), k=0..N)]:    AnimU coloneq display

  (seq(makeU(tvals[k]), k=1..N+1), insequence=true):  AnimU;    

  AnimX coloneq display(seq(makeX(tvals[k]), k=1..N+1), 

  insequence=true):  AnimX;    AnimPh coloneq display(seq(makePh

  (tvals[k]), k=1..N+1), insequence=true):  AnimPh;    AnimP 

  coloneq display(seq(makeP(tvals[k]), k=1..N+1), insequence=true

  ):  AnimP;


                                

