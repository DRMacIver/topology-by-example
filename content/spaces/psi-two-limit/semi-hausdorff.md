---
value: true
status: lean
lean: instance
---
## Proof

We show that for any distinct $x, y \in \Psi_2$ there is a regular open neighbourhood of $x$ omitting $y$.

*Isolated points.* Every isolated point $z$ is clopen: $\{z\}$ is open, and every limit point has an open neighbourhood omitting $z$. Hence both $\{z\}$ and $\Psi_2 \setminus \{z\}$ are regular open, separating any isolated point from every other point in both orders.

*Regular open basic neighbourhoods.* We show that $A_m$, $B_n$, $U_N$, and $V_N$ are regular open:

- For $A_m$, every point outside $A_m$ other than $r$ and the $q_n$ has an open neighbourhood disjoint from $A_m$ (namely $\{z\}$ for isolated $z$, $A_{m'}$ for $m' \ne m$, and $U_{m + 1}$ for $c$). Neither $r$ nor any $q_n$ lies in $\operatorname{int}(\overline{A_m})$: every open neighbourhood of $q_n$ contains $b_{n, k}$ for some $k$, and every open neighbourhood of $r$ contains $b_{M, 0}$ for some $M$, and these isolated points do not lie in $\overline{A_m}$. Thus $\operatorname{int}(\overline{A_m}) = A_m$.
- For $U_N$, every point outside $U_N$ other than $r$ and the $q_n$ has an open neighbourhood disjoint from $U_N$ ($\{z\}$ for isolated $z$, and $A_m$ for $m < N$). Again, no $q_n$ or $r$ lies in $\operatorname{int}(\overline{U_N})$ because of the private points $b_{n, k}$, so $\operatorname{int}(\overline{U_N}) = U_N$.
- Exchanging columns and rows shows that $B_n$ and $V_N$ are regular open.

*Pairs of limit points.* For distinct limit points $x, y$: $A_m$ separates $p_m$ from every other limit point; $B_n$ separates $q_n$ from every other limit point; $U_{m + 1}$ separates $c$ from $p_m$, while $U_0$ separates $c$ from every $q_n$ and from $r$; symmetrically $V_{n + 1}$ and $V_0$ separate $r$ from every other limit point. $\blacksquare$
