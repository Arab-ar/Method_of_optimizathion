# Задача 4 (Часть 1)

### Постановка задачи

$$
\alpha_1 x_1 + \dots + \alpha_n x_n \to \text{extr}, \qquad
\sum_{i=1}^n \frac{1}{x_i} \leqslant 1, \qquad
x_i > 0, \quad \alpha_i \geqslant 0.
$$

## 📄 Документы

*   **[📥 Скачать PDF с подробным решением](./Projects/Задание_4_Часть_1_Вариант_17.pdf)**
*   **[📝 Скачать исходный код LaTeX](./Codes/Задание_4_Часть_1_Вариант_17.tex)**

---

### Решение

Из $x_i>0$ и $\sum 1/x_i \leqslant 1$ следует $x_i \geqslant 1$ — множество замкнуто. Лагранжиан $\mathscr{L} = \lambda_0 \langle \alpha, x \rangle + \lambda_{n+1}(\sum 1/x_i - 1) + \sum \lambda_i(1-x_i)$. Стационарность: $\lambda_0 \alpha_i = \lambda_i + \lambda_{n+1}/x_i^2$.

- **$\lambda_0 = 0$:** все множители нулевые — вырождение.
- **$\lambda_0 > 0$ (минимум), нормировка $\lambda_0 = 1$:**
  - **2.1** ($\alpha \equiv 0$): $J \equiv 0$, любая точка — нестрогий экстремум.
  - **2.2** (смешанный: $\exists\,\alpha_k=0$, $\exists\,\alpha_m>0$): $\lambda_{n+1}=0$, $x_i=1$ при $\alpha_i>0$ ⇒ $\sum 1/x_i > 1$ — противоречие с ограничением; минимум не достигается, $\inf J = \sum_{\alpha_i>0}\alpha_i$.
  - **2.3** ($\alpha_i > 0$ ∀i): при $n\ge2$ из $x_i\ge1$ и $\sum 1/x_i\le1$ следует $x_i>1$, поэтому $\lambda_i=0$, ограничение активно. Точка $x_i^* = S/\sqrt{\alpha_i}$, $\lambda_{n+1}=S^2$, где $S=\sum\sqrt{\alpha_i}$.
- **$\lambda_0 < 0$ (максимум), нормировка $\lambda_0 = -1$:** стационарность даёт $\alpha_i \leqslant 0$, что возможно только при $\alpha \equiv 0$ ⇒ максимум существует лишь в тривиальном случае.

**Достаточное условие (на примере $n=2$):** $\mathscr{L}''(x^*) = \frac{2\lambda_0}{S}\,\mathrm{diag}(\alpha_1^{3/2},\alpha_2^{3/2})$; на направлениях $\alpha_1 h_1 + \alpha_2 h_2 = 0$ форма $h^T\mathscr{L}''h = \frac{2\lambda_0\alpha_1^{3/2}}{\sqrt{\alpha_2}}h_1^2 > 0$ ⇒ строгий локальный минимум.

Для общего $n$ — аналогично, форма положительно определена на всём $\mathbb{R}^n$.

### Итог

- **Все $\alpha_i>0$:** строгий локальный минимум $x_i^* = \frac{\sum\sqrt{\alpha_j}}{\sqrt{\alpha_i}}$, $J_{\min}=\left(\sum\sqrt{\alpha_i}\right)^2$; максимума нет.
- **Все $\alpha_i=0$:** $J\equiv 0$, любая точка — нестрогий экстремум.
- **Смешанный случай:** минимум не достигается ($\inf J = \sum_{\alpha_i>0}\alpha_i$); максимум неограничен.
