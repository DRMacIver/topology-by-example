---
value: false
status: lean
lean: TopologyByExample.AlphaCountableComplement.not_countablyMetacompact
---
Write $X$ for the [countable complement extension](../countable-complement-extension/index.md).
Use the same rational tails $F_n$ as in the
[proof for $X$](../countable-complement-extension/countably-metacompact.md).
They remain closed in the refinement, decrease to the empty set,
and every open superset of $F_n$ in $X$ is dense in $X$.

Let $G_n$ be a refined open superset of $F_n$. Taking interiors and
closures in $X$, the
[criterion for refined open sets](../../theorems/nowhere-dense-refinement-open.md)
gives
$$
 F_n\subseteq G_n\subseteq\operatorname{int}
 \overline{\operatorname{int}G_n}.
$$
The last set is open and dense in $X$, so $\operatorname{int}G_n$
is dense in $X$. Since $X$ is [Baire](../countable-complement-extension/baire.md),
these interiors have nonempty intersection. Hence the $G_n$ cannot
have empty intersection, contrary to the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$
