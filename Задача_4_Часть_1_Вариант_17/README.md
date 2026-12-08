# Задача 4 (Часть 2)

### Постановка задачи

$$
\alpha_1 x_1 + \dots + \alpha_n x_n \to \text{extr}, \qquad
\frac{1}{x_1} + \dots + \frac{1}{x_n} \leqslant 1, \qquad
x_i > 0, \quad \alpha_i \geqslant 0.
$$

## 📄 Документы

* **[📥 Скачать PDF с подробным решением](./Projects/Задание_4_Часть_1_Вариант_17.pdf)**
* **[📝 Скачать исходный код LaTeX](./Codes/Задание_4_Часть_1_Вариант_17.tex)**

---

### Решение

Из $x_i>0$ и $\sum 1/x_i \leqslant 1$ следует $x_i \geqslant 1$ — множество замкнуто. Лагранжиан $\mathscr{L} = \lambda_0 \langle \alpha, x \rangle + \lambda_{n+1}(\sum 1/x_i - 1) + \sum \lambda_i(1-x_i)$. Стационарность: $\lambda_0 \alpha_i = \lambda_i + \lambda_{n+1}/x_i^2$.

- **$\lambda_0=0$:** вырождение, все множители нулевые.
- **$\lambda_0>0$ (min):** нормировка $\mu_i=\lambda_i/\lambda_0$. При всех $\alpha_i>0$: $\mu_i=0$, ограничение активно $\sum 1/x_i=1$ ⇒ $x_i^* = \frac{\sum \sqrt{\alpha_j}}{\sqrt{\alpha_i}}$, $\mu_{n+1}=(\sum\sqrt{\alpha_i})^2$. Достаточное условие: $h^T\mathscr{L}''h = \sum \frac{2\lambda_{n+1}}{(x_i^*)^3}h_i^2>0$ ⇒ строгий локальный минимум.
- **$\lambda_0<0$ (max):** требует $\alpha_i\leqslant 0$ ⇒ при $\alpha\neq 0$ максимума нет.
- **Смешанный случай** ($\exists\,\alpha_k=0$, $\exists\,\alpha_m>0$): $\mu_{n+1}=0$, $x_i=1$ при $\alpha_i>0$ ⇒ $\sum 1/x_i>1$ — противоречие; минимум не достигается, $\inf J = \sum_{\alpha_i>0}\alpha_i$.

### Итог

- **Все $\alpha_i>0$:** строгий локальный минимум $x_i^* = \frac{\sum\sqrt{\alpha_j}}{\sqrt{\alpha_i}}$, $J_{\min}=\left(\sum\sqrt{\alpha_i}\right)^2$; максимума нет.
- **Все $\alpha_i=0$:** $J\equiv 0$, любая точка — нестрогий экстремум.
- **Смешанный:** минимум не достигается, $\inf J = \sum_{\alpha_i>0}\alpha_i$.
