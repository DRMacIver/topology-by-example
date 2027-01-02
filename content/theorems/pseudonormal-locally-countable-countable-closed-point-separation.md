---
name: 'Countable separation at closed points of the quotient of pseudonormal spaces with countable neighbourhoods'
kind: implication
hypotheses: [pseudonormal, locally-countable]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_locallyCountable
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
[countable neighbourhoods at all points](../properties/locally-countable.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

Every class of indistinguishable points lies in a countable
neighbourhood of any one of its members. Thus each class is countable.

Consequently [the quotient is pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
For each closed point $p$ in the quotient and each closed set $F$ missing $p$,
pseudonormality gives disjoint open neighbourhoods of $p$ and $F$, since
$\{p\}$ is countable. $\blacksquare$
