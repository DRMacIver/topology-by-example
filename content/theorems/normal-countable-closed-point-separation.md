---
name: 'Countable separation at closed points of the quotient of a normal space'
kind: implication
hypotheses: [normal]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_normal
---
## Statement

Every [normal](../properties/normal.md) space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The [quotient is normal](kolmogorov-quotient-normal.md).
A closed point and a closed discrete set missing it are disjoint
closed sets, so they have disjoint open neighbourhoods. $\blacksquare$
