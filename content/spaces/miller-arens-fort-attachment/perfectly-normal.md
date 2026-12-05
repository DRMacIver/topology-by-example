---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerArensFort.perfectlyNormalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerArensFort.perfectlyNormalSpace required_pos_ch
---
## Proof

We show that $X$ is regular, normal, and every closed subset of $X$ is a $G_\delta$ set.

*Regularity.* Every point of the open metrizable subspace $M^{\circ}$ has a local base of closed neighbourhoods in $X$. For $x \in D$ and an open neighbourhood $W$ of $x$, choose a collar $C(U, \varepsilon, s) \subseteq W$ with $x \in U$. Since the Arens–Fort space is regular, choose an open neighbourhood $V \subseteq D$ of $x$ with $\overline{V}^D \subseteq U$. Putting $C' = C(V, \varepsilon / 2, s / 2)$, any point $z \in M^{\circ} \cap \overline{C'}^X$ must lie in the closed ball $\overline{B}_M(c_{\langle n, k \rangle}, \frac{1}{2} s(n, k) r_{\langle n, k \rangle}) \subseteq B_M(c_{\langle n, k \rangle}, s(n, k) r_{\langle n, k \rangle})$ for a unique index $\langle n, k \rangle$ with $d_n \in V$ and $d(c_{\langle n, k \rangle}, p_0) < \varepsilon / 2$, because the balls outside $\overline{B}_M(p_0, \varepsilon / 2)$ are locally finite in $M^{\circ}$. Any point $y \in D \cap \overline{C'}^X$ satisfies $y \in \overline{V}^D \subseteq U$, since every collar $C(G, \delta, 1)$ with $G \cap V = \emptyset$ is disjoint from $C'$. Thus $\overline{C'}^X \subseteq C(U, \varepsilon, s) \subseteq W$.

*Normality.* Because $M^{\circ}$ is second countable and $D$ is countable, $X = M^{\circ} \sqcup D$ is Lindelöf (in fact hereditarily Lindelöf). Since every regular Lindelöf space is paracompact (by [regular Lindelöf spaces are paracompact](../../theorems/regular-lindelof-implies-paracompact.md)) and hence normal, $X$ is normal.

*Every closed set is $G_\delta$.* Let $F \subseteq X$ be closed. Because $M^{\circ}$ is metrizable, $F \cap M^{\circ}$ is a $G_\delta$ subset of $M^{\circ}$, so $F \cap M^{\circ} = \bigcap_{m \in \mathbb{N}} G_m$ for open sets $G_m \subseteq M^{\circ}$. For each $y \in D \setminus F$, regularity of $X$ gives an open neighbourhood $V_y$ of $y$ whose closure misses $F$, so $F \subseteq X \setminus \overline{V_y}$. Also $D \setminus F$ is countable because $D$ is countable. Define $W_m = G_m \cup C(D, \frac{1}{m + 1}, 1)$, which is open in $X$ and contains $F$. Then
$$F = \Bigl(\bigcap_{m \in \mathbb{N}} W_m\Bigr) \cap \bigcap_{y \in D \setminus F} \bigl(X \setminus \{y\}\bigr)$$
is a countable intersection of open sets in $X$: every point of $M^{\circ} \setminus F$ misses some $G_m$ and also misses $C(D, \frac{1}{m' + 1}, 1)$ once $\frac{3}{2(m' + 1)} < d(z, p_0)$, while every point of $D \setminus F$ is excluded by its factor $X \setminus \{y\}$. Thus $X$ is perfectly normal. $\blacksquare$
