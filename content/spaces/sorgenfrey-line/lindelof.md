---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.instLindelofSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $\mathbb{S}$. We find a countable
subfamily that still covers.

For each $x \in \mathbb{R}$ choose $U_x \in \mathcal{U}$ and $b_x > x$ with
$[x, b_x) \subseteq U_x$. Put
$$W = \bigcup_{x \in \mathbb{R}} (x, b_x),$$
a union of Euclidean open intervals, and $R = \mathbb{R} \setminus W$. We cover
$W$ and $R$ separately.

*The set $W$ is covered by countably many of the $U_x$.* Give $W$ the subspace
topology of the Euclidean line (not of $\mathbb{S}$). As a subspace of a second
countable space it is second countable, hence Lindelöf, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md).
The intervals $(x, b_x)$, $x \in \mathbb{R}$, are Euclidean open, so they form an
open cover of $W$ in this topology, and it has a countable subcover: there are points $x_1, x_2, \dots$ with
$W = \bigcup_k (x_k, b_{x_k})$. Each $(x_k, b_{x_k})$ lies in $U_{x_k}$.

*The set $R$ is countable.* Let $x < y$ be points of $R$. The intervals
$(x, b_x)$ and $(y, b_y)$ are disjoint: otherwise $y < b_x$, so
$y \in (x, b_x) \subseteq W$, contradicting $y \in R$. Thus the intervals
$(x, b_x)$, $x \in R$, are pairwise disjoint and nonempty. Each contains a
rational number, and these rationals are distinct, so $R$ is countable.

*Conclusion.* The countable family
$\{U_{x_k} : k \ge 1\} \cup \{U_x : x \in R\}$ covers $\mathbb{R}$: a point of
$W$ lies in some $(x_k, b_{x_k}) \subseteq U_{x_k}$, and each $x \in R$ lies in
$[x, b_x) \subseteq U_x$. $\blacksquare$
