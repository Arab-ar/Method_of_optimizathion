restart;
with(plots):
Digits := 15:

# ---------- константы задачи 31 ----------
tau := sqrt(41/21):
TT  := evalf(7/2 + 4*tau):
aa  := evalf((14 + 3*tau)/4):
bb  := evalf(3*tau):
cc  := evalf(tau/4):

x1a  := evalf(-2 + 7*aa - aa^2):
x1ab := evalf(x1a + (7 - 2*aa)*bb):

u  := t -> piecewise(t < aa, -2, t < aa+bb, 0, 6):
x2 := t -> piecewise(t < aa, 7-2*t, t < aa+bb, 7-2*aa,
                     7-2*aa + 6*(t-aa-bb)):
x1 := t -> piecewise(t < aa, -2+7*t-t^2,
                     t < aa+bb, x1a + (7-2*aa)*(t-aa),
                     x1ab + (7-2*aa)*(t-aa-bb) + 3*(t-aa-bb)^2):
p2 := t -> -1 + (2/bb)*(t-aa):

# ---------- статические фоны (одиночные display, без Array) ----------
baseU := display([
  plot([[0,-2],[aa,-2]], color=blue, thickness=3),
  plot([[aa,0],[aa+bb,0]], color=blue, thickness=3),
  plot([[aa+bb,6],[TT,6]], color=blue, thickness=3),
  plot([[aa,-3],[aa,7]], color=gray, linestyle=dash),
  plot([[aa+bb,-3],[aa+bb,7]], color=gray, linestyle=dash),
  textplot([[aa/2,5.2,"u=-2"],[aa+bb/2,1.2,"u=0"],[aa+bb+cc/2,6.2,"u=6"]],
           font=[TIMES,ROMAN,14])
], axes=boxed, labels=["t","u"], view=[0..TT,-3..8],
   gridlines=true, size=[600,400], title="Control u(t)"):

baseX := display([
  plot(x1(t), t=0..TT, color=red, thickness=3),
  plot(x2(t), t=0..TT, color=green, thickness=3),
  plot([[aa,-6],[aa,12]], color=gray, linestyle=dash),
  plot([[aa+bb,-6],[aa+bb,12]], color=gray, linestyle=dash),
  textplot([[TT*0.10,10,"x1(t)"]], color=red, font=[TIMES,ROMAN,14]),
  textplot([[TT*0.58,5.5,"x2(t)"]], color=green, font=[TIMES,ROMAN,14])
], axes=boxed, labels=["t","x"], view=[0..TT,-6..12],
   gridlines=true, size=[600,400], title="States x1(t), x2(t)"):

basePh := display([
  plot([x1(t),x2(t),t=0..TT], color=gray, linestyle=dash, thickness=1),
  pointplot([[-2,7],[x1(aa),x2(aa)],[x1(aa+bb),x2(aa+bb)],[0,0]],
            symbol=solidcircle, symbolsize=10, color=black),
  textplot([[-2,7.5,"start"],[0.4,0.4,"end"]], font=[TIMES,ROMAN,12])
], axes=boxed, labels=["x1","x2"], view=[-4..12,-6..10],
   scaling=constrained, gridlines=true, size=[600,400],
   title="Phase portrait"):

baseP := display([
  plot(p2(t), t=0..TT, color=purple, thickness=3),
  plot([[0,-1],[TT,-1]], color=gray, linestyle=dash),
  plot([[0,1],[TT,1]], color=gray, linestyle=dash),
  plot([[aa,-4],[aa,2.5]], color=gray, linestyle=dash),
  plot([[aa+bb,-4],[aa+bb,2.5]], color=gray, linestyle=dash),
  textplot([[TT*0.05,1.35,"p2=1"],[TT*0.05,-1.45,"p2=-1"]], font=[TIMES,ROMAN,12])
], axes=boxed, labels=["t","p2"], view=[0..TT,-4..2.5],
   gridlines=true, size=[600,400], title="Switching function p2(t)"):

# ---------- покадровые функции (одиночные display) ----------
makeU := proc(tt)
  display([baseU,
    plot([[tt,-3],[tt,7]], color=red, linestyle=dash),
    pointplot([[tt,u(tt)]], symbol=solidcircle, symbolsize=14, color=red),
    textplot([[tt+0.15,u(tt)+0.5,cat("t=",sprintf("%.2f",tt))]],
             font=[TIMES,ROMAN,12])]);
end proc:

makeX := proc(tt)
  display([baseX,
    plot([[tt,-6],[tt,12]], color=gray, linestyle=dash),
    pointplot([[tt,x1(tt)]], symbol=solidcircle, symbolsize=14, color=red),
    pointplot([[tt,x2(tt)]], symbol=solidcircle, symbolsize=14, color=green),
    textplot([[tt+0.15,11,cat("t=",sprintf("%.2f",tt))]],
             font=[TIMES,ROMAN,12])]);
end proc:

makePh := proc(tt)
  local tr;
  if tt > 0 then
    tr := plot([x1(s),x2(s),s=0..tt], color=blue, thickness=3);
  else
    tr := pointplot([[-2,7]], symbol=solidcircle, symbolsize=10, color=blue);
  end if;
  display([basePh, tr,
    pointplot([[x1(tt),x2(tt)]], symbol=solidcircle, symbolsize=16, color=red),
    textplot([[x1(tt)+0.3,x2(tt)+0.5,cat("t=",sprintf("%.2f",tt))]],
             font=[TIMES,ROMAN,14])]);
end proc:

makeP := proc(tt)
  display([baseP,
    plot([[tt,-4],[tt,2.5]], color=red, linestyle=dash),
    pointplot([[tt,p2(tt)]], symbol=solidcircle, symbolsize=14, color=red),
    textplot([[tt+0.15,p2(tt)+0.3,cat("t=",sprintf("%.2f",tt))]],
             font=[TIMES,ROMAN,12])]);
end proc:

# ---------- 4 анимации ПОДРЯД ----------
N := 120:
tvals := [seq(evalf(TT*k/N), k=0..N)]:

AnimU := display(seq(makeU(tvals[k]), k=1..N+1), insequence=true):
AnimU;

AnimX := display(seq(makeX(tvals[k]), k=1..N+1), insequence=true):
AnimX;

AnimPh := display(seq(makePh(tvals[k]), k=1..N+1), insequence=true):
AnimPh;

AnimP := display(seq(makeP(tvals[k]), k=1..N+1), insequence=true):
AnimP;
