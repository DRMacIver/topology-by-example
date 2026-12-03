---
value: true
status: lean
lean: instance
---
## Proof

Let $\mathcal{U}$ be an open cover of $M$. Choose $U_a \in \mathcal{U}$ containing $a$, and for each $\alpha < \omega_1$ choose $U_\alpha \in \mathcal{U}$ containing $c_\alpha$. Consider the family
$$\mathcal{V} = \{U_a\} \cup \{U_\alpha \cap R_\alpha^M : \alpha < \omega_1\} \cup \bigl\{\{a_{\alpha\beta}\} : \alpha, \beta < \omega_1\bigr\}.$$
Every member of $\mathcal{V}$ is open in $M$ and contained in a member of $\mathcal{U}$, and $\mathcal{V}$ covers $M$. Since the rows $R_\alpha^M$ are pairwise disjoint and do not contain $a$, every point of $M$ belongs to at most three members of $\mathcal{V}$: possibly $U_a$, at most one set $U_\alpha \cap R_\alpha^M$, and (if it is a cell) its own singleton. Thus $\mathcal{V}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
