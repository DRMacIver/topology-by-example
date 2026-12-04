---
value: true
status: lean
lean: TopologyByExample.KnasterNyikosBouquet.hasDispersionPoint
lean_proof: 'by exact TopologyByExample.KnasterNyikosBouquet.hasDispersionPoint required_pos_diamond'
---
## Proof

We show that $B(D)$ is connected and that $B(D) \setminus \{a\}$ is totally disconnected, so that $a$ is a dispersion point of $B(D)$.

*Connectedness.* For each $x \in D$, define $\iota_x : K \to B(D)$ by $\iota_x(p) = a$, $\iota_x(b_0) = \beta(x)$, and $\iota_x(z) = \pi(x, z)$ for $z \in K^{\circ}$. Given any open set $U \subseteq B(D)$, if $a \in U$ with radius $r > 0$, then every $w \in K$ with $d(w, p) < \min(r, d_0)$ satisfies $\iota_x(w) \in U$; if $\beta(x) \in U$ with collar radius $\varepsilon > 0$, then every $w \in K$ with $d(w, b_0) < \min(\varepsilon, d_0)$ satisfies $\iota_x(w) \in U$; and at any $z \in K^{\circ}$ with $\pi(x, z) \in U$, an open ball in $K^{\circ}$ around $z$ stays inside $\iota_x^{-1}(U)$. Thus each $\iota_x$ is continuous. Because [the Knaster–Kuratowski fan is connected](../knaster-kuratowski-fan/connected.md), each image $\iota_x(K)$ is connected and contains $a$. Since $D$ is nonempty, $B(D) = \bigcup_{x \in D} \iota_x(K)$, so $B(D)$ is connected.

*Total disconnectedness of $B(D) \setminus \{a\}$.* Define $\rho_D : B(D) \setminus \{a\} \to D$ by $\rho_D(\beta(x)) = x$ and $\rho_D(\pi(x, z)) = x$, and define $\rho_K : B(D) \setminus \{a\} \to K \setminus \{p\}$ by $\rho_K(\beta(x)) = b_0$ and $\rho_K(\pi(x, z)) = z$. For any open set $V \subseteq D$, $\rho_D^{-1}(V) = S(V) \setminus \{a\}$ is open in $B(D) \setminus \{a\}$, so $\rho_D$ is continuous. For any open set $W \subseteq K \setminus \{p\}$, if $b_0 \in W$ then $W$ contains an $\varepsilon$-ball around $b_0$ in $K \setminus \{p\}$, so $\rho_K^{-1}(W)$ satisfies conditions (2) and (3) of the topology on $B(D)$ and is open in $B(D) \setminus \{a\}$; thus $\rho_K$ is continuous. The product map $(\rho_D, \rho_K) : B(D) \setminus \{a\} \to D \times (K \setminus \{p\})$ is continuous and injective. Because $D$ is totally disconnected (it is [scattered](../nyikos-diamond-dowker/scattered.md) and [Hausdorff](../nyikos-diamond-dowker/t2.md), and [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)) and [removing the apex from the Knaster–Kuratowski fan leaves a totally disconnected space](../knaster-kuratowski-fan/results/dispersion-point.md), the product $D \times (K \setminus \{p\})$ is totally disconnected, and therefore so is $B(D) \setminus \{a\}$. $\blacksquare$
