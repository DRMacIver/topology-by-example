---
name: 'Countable separation at closed points of the quotient of a regular space'
kind: implication
hypotheses: [regular]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_regular
---
## Statement

Every [regular](../properties/regular.md) space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The [quotient is regular](kolmogorov-quotient-regular.md).
In it a point and a closed set missing it have disjoint open
neighbourhoods. $\blacksquare$
