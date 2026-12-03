---
value: true
status: lean
lean: instance
---
## Proof

Let $\mathcal{U}$ be an open cover of $Y$. For each $r \in \mathbb{R}$, choose $U_r \in \mathcal{U}$ containing $x_r$ and set $W_r = U_r \cap C^+(\{r\}) \cap Y$. Consider the family of open sets
$$
\mathcal{W} = \{W_r : r \in \mathbb{R}\} \cup \{\{y\} : y \in X_{\mathrm{fin}}\}.
$$
Every $W_r$ lies in $U_r \in \mathcal{U}$, every $\{y\}$ lies in any member of $\mathcal{U}$ containing $y$, and $\mathcal{W}$ covers $Y = M \cup X_{\mathrm{fin}}$.

To check point-finiteness: each principal point $x_s$ belongs only to $W_s$ (since $x_s \in C^+(\{r\})$ implies $s \in \{r\}$, hence $r = s$), and each $y \in X_{\mathrm{fin}}$ belongs only to $\{y\}$ and to those $W_r$ for which $\{r\} \in \operatorname{supp}(y)$, of which there are finitely many because $\operatorname{supp}(y)$ is finite. Thus $\mathcal{W}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
