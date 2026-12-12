
# Задача 28

$$T \to \inf$$

$$\dot x_1 = u_1,\quad \dot x_2 = u_2,\qquad u_1\in[-5,4],\quad u_2\in[-1,3],$$

$$x_1(0)=3,\quad x_2(0)=2,\qquad x_1(T)=0,\quad x_2(T)=0.$$

## 📄 Документы

* **[📥 Скачать PDF с подробным решением](./Projects/Задача_28_Часть_2_Вариант_17.pdf)**
* **[📝 Скачать исходный код LaTeX](./Codes/Задача_28_Часть_2_Вариант_17.tex)**

---

## Кратко

1. $\(\dot p_1=\dot p_2=0\)$, $\(p_i\equiv\lambda_i=-\lambda_{i+2}\).$
2. $U$ — прямоугольник, ПМП распадается:
   \[
   $\min_{u_1\in[-5,4]}(-\lambda_1u_1),\qquad$
   $\min_{u_2\in[-1,3]}(-\lambda_2u_2).$
   \]
3. $\((\lambda_1,\lambda_2)=(0,0)\)$ отбрасывается.  
   $\(\lambda_1\neq0\Rightarrow \hat u_1=-5,\ T=3/5\)$, но для $\(x_2\)$ нужно $\(\int_0^{3/5}u_2\,dt=-2\)$, невозможно.  
   $\(\lambda_1=0,\ \lambda_2\neq0\Rightarrow \hat u_2=-1,\ T=2,\ \lambda_2<0\).$
4. Прямая проверка:
   \[
   $0=x_2(T)=2+\int_0^T u_2\,dt\ge 2-T$
   $\Rightarrow T\ge2.$
   \]
   При $\(u_2\equiv-1\): \(T=2\).$
5. Ответ:
   \[
   $\hat T=2,\quad \hat u_2\equiv-1,\quad \hat x_2(t)=2-t,$
   \]
   \[
   $\hat u_1\in[-5,4],\quad \int_0^2\hat u_1\,dt=-3,\quad$
   $\hat x_1(t)=3+\int_0^t\hat u_1(s)\,ds.$
   \]
   Минимум по $T$ не строгий: $\(u_1\)$ не единственно.
