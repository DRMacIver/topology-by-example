---
name: 'Countable separation at closed points of the quotient of pseudonormal spaces with no nontrivial convergent sequences'
kind: implication
hypotheses: [pseudonormal, '~has-nontrivial-convergent-sequence']
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_noSequence
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

An infinite class of indistinguishable points would contain an
injective sequence. Every neighbourhood of a point in the class
contains the entire class, so this sequence would converge to that
point. Thus each class is finite.

Consequently [the quotient is pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
For each closed point $p$ in the quotient and each closed set $F$ missing $p$,
pseudonormality gives disjoint open neighbourhoods of $p$ and $F$, since
$\{p\}$ is countable. $\blacksquare$
