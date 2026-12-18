---
name: Countable strongly Choquet T₁ spaces are scattered
kind: implication
hypotheses: [countable, strongly-choquet, t1]
conclusion: scattered
status: lean
lean: TopologyByExample.StronglyChoquetSpace.scattered_of_countable
---
## Statement

Every [countable](../properties/countable.md)
[strongly Choquet](../properties/strongly-choquet.md)
[$T_1$](../properties/t1.md) space is [scattered](../properties/scattered.md).

## Proof

Suppose a nonempty subspace $S$ has no isolated point. Enumerate the
whole space as $a_0,a_1,\ldots$ with repetitions allowed. At round $n$
the first player marks a point of $S$ in the previous reply distinct
from $a_n$, and plays an open neighbourhood inside that reply missing
$a_n$. This is possible by the choice of $S$ and the $T_1$ property,
starting with the whole space as previous reply. Every play following
this rule has empty intersection, a contradiction. $\blacksquare$
