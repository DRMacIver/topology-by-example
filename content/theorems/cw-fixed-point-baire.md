---
name: A CW-complex with the fixed-point property is Baire
kind: implication
hypotheses: [cw-complex, fixed-point-property]
conclusion: baire
status: lean
lean: TopologyByExample.CWComplexes.cw_fixedPointProperty_baire
---
## Statement

A [CW-complex](../properties/cw-complex.md) with the
[fixed-point property](../properties/fixed-point-property.md)
is [Baire](../properties/baire.md).

## Proof

Let $X^n$ be the closed $n$-skeleton. These sets eventually contain
each compact subset. Suppose some nonempty open set $U$ misses all
their interiors. Choose $x_0\in U\setminus X^0$. Given $x_n$ in
$U\setminus X^n$, its path component there is open in $X$ by local
path connectedness, so it contains a point $x_{n+1}$ outside $X^{n+1}$.
This gives [paths escaping the skeleta](escaping-paths-fixed-point.md),
contradicting the fixed-point property. Here the complex is completely
regular and a $k_1$-space, since it is normal Hausdorff and
[sequential](cw-complex-implies-sequential.md).

Thus every nonempty open set contains a nonempty open subset $V$
lying in one skeleton. Take a cell of largest dimension meeting $V$.
Its intersection with $V$ is open in $V$, since the open cells of
top dimension are open in the corresponding skeleton. This gives
a nonempty open set inside a compact closed cell, hence an open Baire
subspace. Every nonempty open set contains such a subspace, so $X$
is Baire. $\blacksquare$
