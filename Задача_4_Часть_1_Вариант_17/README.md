# Задача 4 (Часть 2)

### Постановка задачи

Найти экстремум функции:

$$
\alpha_1 x_1 + \alpha_2 x_2 + \dots + \alpha_n x_n \to \text{extr}
$$

при ограничениях:

$$
\frac{1}{x_1} + \frac{1}{x_2} + \dots + \frac{1}{x_n} \leqslant 1, \qquad x_i > 0, \quad \alpha_i \geqslant 0.
$$

## 📄 Документы

*   **[📥 Скачать PDF с подробным решением](./Projects/Задача_4_Часть_2_Вариант_17.pdf)**
*   **[📝 Скачать исходный код LaTeX](./Codes/Задача_4_Часть_2_Вариант_17.tex)**

---

### Алгоритм действий (кратко)

1. **Функция Лагранжа:** $\mathscr{L}$ = $\lambda_0 \langle \alpha, x \rangle$ + $\lambda_{n+1}\!\left(\sum \frac{1}{x_i}$ - $1\right)$ - $\sum \lambda_i x_i$; стационарность, дополняющая нежесткость, условия знаков.

2. **$\alpha_i > 0$:** $x_i^* = \frac{\sum \sqrt{\alpha_j}}{\sqrt{\alpha_i}}$, ограничение активно: $\sum \frac{1}{x_i^*} = 1$.

3. **Матрица Гессе:** $\mathscr{L}'' = \operatorname{diag}\!\left(\frac{2\lambda_{n+1}}{x_i^3}\right) > 0$ на критическом конусе $\Rightarrow$ строгий локальный минимум, $J_{\min} = \left(\sum \sqrt{\alpha_i}\right)^2$.

4. **$\alpha_i \equiv 0$:** $J \equiv 0$, любая допустимая точка — нестрогий экстремум.

### Итог

При $\alpha_i > 0$ — строгий локальный минимум в точке $x_i^*$; максимума нет. При $\alpha_i \equiv 0$ — $J \equiv 0$.
