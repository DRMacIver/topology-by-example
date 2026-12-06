---
value: true
status: lean
lean: TopologyByExample.CompactParacompactProfiles.knasterTychonoffPlankBouquet_paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $B(D)$. We cover the apex and the compact subset $\beta(D)$ by finitely many canonical open sets, then refine $\mathcal{U}$ independently on the bounded-away part of each metrizable petal $K^{\circ}$.

*Covering the apex and $\beta(D)$.* Choose $U_a \in \mathcal{U}$ with $a \in U_a$. By openness of $U_a$, there exists $r_0 > 0$ such that the apex ball $A(r_0)$ lies in $U_a$; put $r = \min(r_0, d_0 / 3) > 0$, so $A(r) \subseteq U_a$. For each $x \in D$, choose $U_x \in \mathcal{U}$ with $\beta(x) \in U_x$; by openness of $U_x$, there exist an open neighbourhood $V_x \subseteq D$ of $x$ and $\varepsilon_x > 0$ such that the collar $N(V_x, \varepsilon_x)$ lies in $U_x$. Because the [Tychonoff plank](../tychonoff-plank/index.md) $D$ is compact, finitely many sets $V_{x_1}, \dots, V_{x_m}$ cover $D$ (with $m \ge 1$ as $D$ is nonempty). Put $\varepsilon = \min_{1 \le i \le m} \varepsilon_{x_i} > 0$.

*Refining on each petal.* Define the closed subset $F = \{z \in K^{\circ} : d(z, p) \ge r \text{ and } d(z, b_0) \ge \varepsilon\}$ and the open subset $G = \{z \in K^{\circ} : d(z, p) > r / 2 \text{ and } d(z, b_0) > \varepsilon / 2\}$ of $K^{\circ}$, so $F \subseteq G$. For each $x \in D$, let $\pi_x : K^{\circ} \to B(D)$ be the open embedding $z \mapsto \pi(x, z)$. The family
$$\mathcal{C}_x = \{K^{\circ} \setminus F\} \cup \{\pi_x^{-1}(U) \cap G : U \in \mathcal{U}\}$$
is an open cover of $K^{\circ}$. Because $K^{\circ}$ is metrizable and [metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md), $\mathcal{C}_x$ admits a locally finite open refinement $\mathcal{R}_x$ covering $K^{\circ}$. Put
$$\mathcal{W}_x = \{W \in \mathcal{R}_x : W \subseteq G \text{ and } \exists U \in \mathcal{U},\; \pi_x(W) \subseteq U\}.$$
Every $z \in F$ lies in some $W \in \mathcal{R}_x$; since $W$ meets $F$, it cannot be contained in $K^{\circ} \setminus F$, so $W \in \mathcal{W}_x$.

*Combining the refinement.* Define
$$\mathcal{V} = \{A(r)\} \cup \{N(V_{x_i}, \varepsilon_{x_i}) : 1 \le i \le m\} \cup \bigcup_{x \in D} \{\pi_x(W) : W \in \mathcal{W}_x\}.$$
Each member of $\mathcal{V}$ is open in $B(D)$ (since $\pi_x$ is an open embedding) and is contained in a member of $\mathcal{U}$. To see that $\mathcal{V}$ covers $B(D)$: $a \in A(r)$; each $\beta(x)$ lies in $N(V_{x_i}, \varepsilon_{x_i})$ for some $i$ with $x \in V_{x_i}$; and each petal point $\pi(x, z)$ lies in $A(r)$ if $d(z, p) < r$, in $N(V_{x_i}, \varepsilon_{x_i})$ (choosing $i$ with $x \in V_{x_i}$, since $\varepsilon \le \varepsilon_{x_i}$) if $d(z, b_0) < \varepsilon$, and in $\pi_x(W)$ for some $W \in \mathcal{W}_x$ if $z \in F$.

Finally, $\mathcal{V}$ is locally finite. The finite subfamily $\{A(r)\} \cup \{N(V_{x_i}, \varepsilon_{x_i}) : 1 \le i \le m\}$ is locally finite at every point. For the remaining subfamily $\mathcal{V}' = \bigcup_{x \in D} \{\pi_x(W) : W \in \mathcal{W}_x\}$:
- at $a$, the open neighbourhood $A(r / 2)$ misses $\pi_x(G)$ and hence misses every member of $\mathcal{V}'$;
- at $\beta(x)$, the open neighbourhood $N(D, \varepsilon / 2)$ misses $\pi_y(G)$ for all $y \in D$ and hence misses every member of $\mathcal{V}'$;
- at $\pi(x, z)$, local finiteness of $\mathcal{R}_x$ in $K^{\circ}$ gives an open neighbourhood $O \subseteq K^{\circ}$ of $z$ meeting only finitely many members of $\mathcal{R}_x$, and $\pi_x(O)$ is an open neighbourhood of $\pi(x, z)$ in $B(D)$ disjoint from $\pi_y(K^{\circ})$ for all $y \ne x$, so it meets only finitely many members of $\mathcal{V}'$.

Hence $B(D)$ is paracompact. $\blacksquare$
