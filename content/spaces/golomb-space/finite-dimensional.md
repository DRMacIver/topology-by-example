---
value: false
status: lean
lean: TopologyByExample.ClosureSequences.arithmetic_not_finite_dimensional
lean_proof: TopologyByExample.ClosureSequences.arithmetic_not_finite_dimensional TopologyByExample.golombModuli
---
The factorials form a [closed discrete set](collectionwise-hausdorff.md)
$D$. Every open set containing infinitely many factorials is dense, since
the closure of each nonempty open set contains all sufficiently large
factorials.

For any $m\ge 2$, partition $D$ into $m$ infinite sets $D_i$ and put
$U_i=X\setminus(D\setminus D_i)$. These sets form an open cover. In any
open shrinking that still covers $X$, the $i$th set must contain $D_i$
and hence is dense. Finitely many dense open sets have dense intersection,
so some point belongs to all $m$ sets of the shrinking. As $m$ was arbitrary,
the covering dimension is infinite. $\blacksquare$
