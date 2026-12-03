---
value: false
status: lean
lean: TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
---
Suppose that $K = \bigcup_n K_n$ with each $K_n$ compact. Each $K_n$ is closed in the plane, so the
sets $Z_n = \{(c, y) \in \mathbb{R}^2 : \ell(c, y) \in K_n\}$ are closed in the plane, $\ell$ being
continuous. Let
$$G = \{(c, y) : c \in F,\ 0 < y < \tfrac12,\ y \notin \mathbb{Q}\}, \qquad
M = \{(c, y) : c \in F,\ 0 < y < \tfrac12,\ y \in \mathbb{Q}\}.$$
Every point of $G$ is mapped by $\ell$ into $K$, so $G \subseteq \bigcup_n Z_n$. No point of $M$ is:
for $(c, y) \in M$ the point $\ell(c, y)$ is not $p$, since $y < \tfrac12$, and it lies on no
segment $L(c')$ with $c' \ne c$ at height $y$, since $c'(1 - 2y) + y \ne c(1 - 2y) + y$; it lies on
$L(c)$ at the rational height $y$ with $c \in F$, so it is not in $K$. Hence $M$ is disjoint from
$\bigcup_n Z_n$.

Let $Q = C \times [0, \tfrac12]$, a compact subset of the plane and hence a
[Baire space](../../theorems/regular-weakly-locally-compact-implies-baire.md). The set $G$ is a
$G_\delta$ set of the plane: $F = C \cap \bigcap_{e \in E} (\mathbb{R} \setminus \{e\})$ is the
intersection of countably many open sets and a closed set (which is a countable intersection of
open sets in a metric space), since [$E$ is countable](results/endpoints.md); the irrationals are
the intersection of the open sets $\mathbb{R} \setminus \{q\}$, $q \in \mathbb{Q}$. Hence $G$ is a
$G_\delta$ set of $Q$, and so is $Q \setminus \bigcup_n Z_n = Q \cap \bigcap_n (\mathbb{R}^2
\setminus Z_n)$.

Both $G$ and $Q \setminus \bigcup_n Z_n$ are dense in $Q$: near any $(c, y) \in Q$ there are points $(c', y')$ with
$c' \in F$, [as close to $c$ as we like](results/endpoints.md), and $y' \in (0, \tfrac12)$ close to
$y$, chosen to be irrational (giving a point of $G$) or rational (giving a point of $M \subseteq Q \setminus \bigcup_n Z_n$).
In a Baire space the intersection of two dense $G_\delta$ sets is a countable intersection of dense
open sets, hence dense and in particular nonempty, since $Q$ is nonempty. Yet every point of $G$ lies
in $\bigcup_n Z_n$. This contradiction shows that $K$ is not σ-compact. $\blacksquare$
