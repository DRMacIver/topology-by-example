---
name: Which points are joined by embedded arcs
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_isEmbedding_path_iff
order: 14
---
## Statement

Let $x, y \in \mathcal{C}$. There is a path $\gamma : [0, 1] \to \mathcal{C}$ from $x$ to $y$ that
is a homeomorphism onto its image if and only if $x \notin \overline{\{y\}}$ and
$y \notin \overline{\{x\}}$.

## Proof

We use the notation of the proof that [$\mathcal{C}$ is injectively path connected](../injectively-path-connected.md): the
smallest open neighbourhoods $N_a$, the sets of factors $P$, $Q$ and $R$, the intervals
$(r_j, s_j)$ and the numbers $\delta_n = 1/(n + 3)$.

*If such a path exists.* Suppose $x \in \overline{\{y\}}$. Then every open set containing $x$
contains $y$. Since $\gamma$ is a homeomorphism onto its image, every open subset of $[0, 1]$
containing $0$ would then contain $1$, which fails for $[0, 1/2)$. Exchanging the roles of $x$ and
$y$ (and of $0$ and $1$), $y \notin \overline{\{x\}}$ as well.

*If $x \notin \overline{\{y\}}$ and $y \notin \overline{\{x\}}$.* The closure of $\{y\}$ is
$\prod_X \overline{\{y_X\}}$, so some factor $X^*$ has $x_{X^*} \notin \overline{\{y_{X^*}\}}$,
that is, $y_{X^*} \notin N_{x_{X^*}}$; likewise some factor $Y^*$ has
$x_{Y^*} \notin N_{y_{Y^*}}$ (possibly $Y^* = X^*$). Remove $X^*$ and $Y^*$ from $P$, $Q$ and $R$;
these sets stay infinite. Define $\gamma$ on the factors of $P$, $Q$, $R$ and on the factors outside
$P \cup Q \cup R \cup \{X^*, Y^*\}$ as in the proof of injective path connectedness, and on $X^*$ and $Y^*$ by
the constant value $x_X$ on $[0, 1/3]$, a path from $x_X$ to $y_X$ on $[1/3, 2/3]$ and the constant
value $y_X$ on $[2/3, 1]$. This is a path from $x$ to $y$. The open set
$A^* = \gamma_{X^*}^{-1}(N_{x_{X^*}})$ contains $[0, 1/3]$ and is contained in $[0, 2/3)$, and the
open set $B^* = \gamma_{Y^*}^{-1}(N_{y_{Y^*}})$ contains $[2/3, 1]$ and is contained in
$(1/3, 1]$.

Let $\tau$ be the topology on $[0, 1]$ consisting of the preimages under $\gamma$ of the open sets
of $\mathcal{C}$. Every set in $\tau$ is open in the usual topology, as $\gamma$ is continuous.
Conversely $\tau$ contains

- each interval $(r_j, s_j) = \gamma_{Z_j}^{-1}(\{q_j\})$, since $\{q_j\}$ is open in $Z_j$;
- each $[0, \delta_n) = A_n \cap A^*$: both sets contain $[0, \delta_n)$, since
  $\delta_n \le 1/3$, while $A_n \subseteq [0, \delta_n) \cup (1 - \delta_n, 1]$ and $A^*$ does not
  meet $(1 - \delta_n, 1] \subseteq (2/3, 1]$;
- each $(1 - \delta_n, 1] = B_n \cap B^*$, in the same way.

These sets form a base of the usual topology of $[0, 1]$: an open set containing a point
$t \in (0, 1)$ contains some $(r_j, s_j) \ni t$, one containing $0$ contains some $[0, \delta_n)$,
and one containing $1$ contains some $(1 - \delta_n, 1]$. So $\tau$ is the usual topology. In
particular $\gamma$ is injective: if $\gamma(s) = \gamma(t)$, every set in $\tau$ contains both $s$
and $t$ or neither, so $s = t$. An injective continuous map whose preimages of open sets are
exactly the open sets of its domain is a homeomorphism onto its image. $\blacksquare$

So the injective paths that make $\mathcal{C}$ [injectively path connected](../injectively-path-connected.md) cannot in
general be taken to be homeomorphisms onto their images: two distinct points one of which lies in
the closure of the other, such as two points that differ only in a coordinate in a Sierpiński
factor, are joined by no such path.
