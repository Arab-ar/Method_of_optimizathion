# Задача 22

$$T\to\inf,\qquad \dot x_1=x_2+u_1,\quad \dot x_2=-x_1+u_2,\qquad |u_1|\le1,\ \ 0\le u_2\le1,$$

$$x(0)=\xi,\qquad x(T)=0.$$

## 📄 Документы
* **[📥 PDF с решением](./Projects/Задача_22_Часть_2_Вариант_17.pdf)**
* **[📝 Исходник LaTeX](./Codes/Задача_22_Часть_2_Вариант_17.tex)**

---

**Аппарат.** $p\in V^*$ — ковектор (строка), $pv$ — спаривание; $q=B^*p=pB$ — переключательная
функция; $M(t)=s_W(q)$ — опорная функция $W$ (максимум — в вершине, чей конус нормалей содержит $q$).

**Необходимые условия.**
- $\dot p=-pA$; при $A^T=-A$ ковектор вращается по часовой, $|p|=C>0$; переключения каждые $\pi/2$.
- $\hat u_1=\operatorname{sign}p_1=\operatorname{sign}\cos(t-\varphi)$, $\hat u_2=\frac{1+\operatorname{sign}p_2}{2}=\frac{1-\operatorname{sign}\sin(t-\varphi)}{2}$.
- Свободное $T$: $\lambda_0=p(T)\dot x(T)=\max_{u\in W}p(T)(A\hat x(T)+Bu)$;
  автономность $\Rightarrow p(t)(A\hat x+B\hat u)\equiv\lambda_0=M(\hat T)\ge0$.

**Синтез — обратный ход из нуля.** $\zeta'=i\zeta-w$: поворот против часовой вокруг $c_j=-iw_j$:
$c_1=1-i,\ c_2=1+i,\ c_3=i,\ c_4=-i$. Клетка $\mathcal M_k^{(j)}$: $k$ переключений, первая назад
вершина $w^{(j)}$ (назад $w^{(j)}\to w^{(j+1)}\bmod 4$); дуги: последняя $\alpha$, первая $\beta$,
средние $\pi/2$; $0<\alpha,\beta\le\pi/2$.
- $k=0$: $\hat T=\alpha$, $\varphi=j\pi/2$ (не единственно).
- $k\ge1$: $\hat T=\alpha+\beta+(k-1)\frac{\pi}{2}$, $\varphi=\beta+(j+k-1)\frac{\pi}{2}\pmod{2\pi}$.

**Достаточность.** $\frac{d}{dt}(px)=pBu \Rightarrow -p(0)\xi=\int_0^T pBu\,dt\le\int_0^T M\,dt$;
$M=|p_1|+\max(p_2,0)\ge0$, нули изолированы $\Rightarrow T\ge\hat T$; равенство $\Rightarrow u=\hat u$ п.в. —
**абсолютный строгий сильный минимум**. Геометрия: $\mathcal R_T=\int_0^T(-e^{-As}B)W\,ds$
(интеграл Аумана), $-p(0)$ — опорный ковектор к $\mathcal R_{\hat T}$ в точке $\xi$.

**Алгоритм.** $\xi\Rightarrow(k,j)\Rightarrow(\alpha,\beta)\Rightarrow\hat T,\varphi$.
