---
value: true
status: lean
lean: instance
---
## Proof

Let $\mathcal{U}$ be an open cover of $E_0$. Choose $U_a, U_b \in \mathcal{U}$ containing $a$ and $b$ respectively, and for each $\alpha < \omega_1$ choose $U_\alpha \in \mathcal{U}$ containing $c_\alpha$. Consider the family
$$\mathcal{V} = \{U_a, U_b\} \cup \{U_\alpha \cap R_\alpha : \alpha < \omega_1\} \cup \bigl\{\{x\} : x \text{ is a cell of } E_0\bigr\}.$$
Every member of $\mathcal{V}$ is open and contained in a member of $\mathcal{U}$ (each cell belongs to some member of $\mathcal{U}$), and $\mathcal{V}$ covers $E_0$. Since the rows $R_\alpha$ are pairwise disjoint and contain neither apex, every point of $E_0$ belongs to at most four members of $\mathcal{V}$: possibly $U_a$ and $U_b$, at most one set $U_\alpha \cap R_\alpha$, and (if it is a cell) its own singleton. Thus $\mathcal{V}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
