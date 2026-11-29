---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.instLindelofSpace
---
## Proof

Let $\mathcal{U}$ be an open cover. For each $x \in \mathbb{R}$ choose
$U_x \in \mathcal{U}$ and $b_x > x$ with $[x, b_x) \subseteq U_x$.

Let $W = \bigcup_x (x, b_x)$, a union of Euclidean open intervals. In the
Euclidean topology $\mathbb{R}$ is second countable, so every family of
Euclidean open sets has a countable subfamily with the same union (the
argument of [second-countable-implies-lindelof](../../theorems/second-countable-implies-lindelof.md),
applied to the subspace $W$); hence there are countably many points $x_1, x_2,
\dots$ with $W = \bigcup_k (x_k, b_{x_k})$.

Let $R = \mathbb{R} \setminus W$. For distinct $x < y$ in $R$, the intervals
$(x, b_x)$ and $(y, b_y)$ are disjoint: otherwise $y < b_x$, so
$y \in (x, b_x) \subseteq W$, contradicting $y \in R$. The intervals
$(x, b_x)$, $x \in R$, are thus pairwise disjoint and nonempty; each contains a
rational, so there are countably many, and $R$ is countable.

The countable family $\{U_{x_k}\} \cup \{U_x : x \in R\}$ covers $\mathbb{R}$:
points of $W$ lie in some $(x_k, b_{x_k}) \subseteq U_{x_k}$, and each $x \in R$
lies in $U_x$. $\blacksquare$

(Mathlib's `Counterexamples.SorgenfreyLine` does not state this. The Lean
proof follows the argument above, through
`TopologyByExample.exists_countable_forall_mem_Ico`.)
