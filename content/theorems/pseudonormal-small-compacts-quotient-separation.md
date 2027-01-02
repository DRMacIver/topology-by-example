---
name: 'Countable compact subsets and pseudonormality give separation in the quotient'
kind: implication
hypotheses: [pseudonormal, compact-sets-countable]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_small_compacts
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
[only countable compact subsets](../properties/compact-sets-countable.md)
has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

Each class of indistinguishable points is countable. Indeed, the class
of $x$ lies in the intersection of all open neighbourhoods of $x$,
which is compact since any open set covering $x$ covers the intersection.

Thus [pseudonormality passes to the quotient](kolmogorov-quotient-pseudonormal-countable-fibres.md).
It separates a closed singleton from every closed set missing it, since
the singleton is countable. $\blacksquare$
