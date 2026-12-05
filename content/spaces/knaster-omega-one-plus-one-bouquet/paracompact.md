---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOnePlusOneBouquet.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $B(D)$. We cover the apex and the compact subset $\beta(D)$ by finitely many canonical open sets, then refine $\mathcal{U}$ independently on the bounded-away part of each metrizable petal $K^{\circ}$.

*Covering the apex and $\beta(D)$.* Choose $U_a \in \mathcal{U}$ with $a \in U_a$ and $r_0 > 0$ such that $A(r_0) \subseteq U_a$; put $r = \min(r_0, d_0 / 3) > 0$. For each $x \in D$, choose $U_x \in \mathcal{U}$ with $\beta(x) \in U_x$, an open neighbourhood $V_x \subseteq D$ of $x$, and $\varepsilon_x > 0$ with $N(V_x, \varepsilon_x) \subseteq U_x$. Because [the closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md) is compact, finitely many sets $V_{x_1}, \dots, V_{x_m}$ cover $D$ (with $m \ge 1$). Put $\varepsilon = \min_{1 \le i \le m} \varepsilon_{x_i} > 0$.

*Refining on each petal.* Let $F = \{z \in K^{\circ} : d(z, p) \ge r \text{ and } d(z, b_0) \ge \varepsilon\}$ and $G = \{z \in K^{\circ} : d(z, p) > r / 2 \text{ and } d(z, b_0) > \varepsilon / 2\}$, so $F \subseteq G$. For each $x \in D$, let $\pi_x : K^{\circ} \to B(D)$ be the open embedding $z \mapsto \pi(x, z)$. Because $K^{\circ}$ is metrizable and [metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md), the open cover $\{K^{\circ} \setminus F\} \cup \{\pi_x^{-1}(U) \cap G : U \in \mathcal{U}\}$ of $K^{\circ}$ admits a locally finite open refinement $\mathcal{R}_x$. Set
$$
\mathcal{W}_x = \{W \in \mathcal{R}_x : W \subseteq G \text{ and } \exists U \in \mathcal{U},\; \pi_x(W) \subseteq U\};
$$
every $z \in F$ lies in some $W \in \mathcal{W}_x$.

*Combining the refinement.* Define
$$
\mathcal{V} = \{A(r)\} \cup \{N(V_{x_i}, \varepsilon_{x_i}) : 1 \le i \le m\} \cup \bigcup_{x \in D} \{\pi_x(W) : W \in \mathcal{W}_x\}.
$$
Then $\mathcal{V}$ is an open cover of $B(D)$ refining $\mathcal{U}$. The finite subfamily $\{A(r)\} \cup \{N(V_{x_i}, \varepsilon_{x_i}) : 1 \le i \le m\}$ is locally finite everywhere. For the remaining subfamily $\mathcal{V}' = \bigcup_{x \in D} \{\pi_x(W) : W \in \mathcal{W}_x\}$: $A(r / 2)$ misses every member of $\mathcal{V}'$; $N(D, \varepsilon / 2)$ misses every member of $\mathcal{V}'$; and at any $\pi(x, z)$, an open neighbourhood $O \subseteq K^{\circ}$ of $z$ meeting only finitely many members of $\mathcal{R}_x$ maps to $\pi_x(O)$, which meets only finitely many members of $\mathcal{V}'$. Thus $\mathcal{V}$ is locally finite, so $B(D)$ is paracompact. $\blacksquare$
