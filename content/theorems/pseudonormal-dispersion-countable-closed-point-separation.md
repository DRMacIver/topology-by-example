---
name: 'Countable separation at closed points of the quotient of pseudonormal spaces with a countable dispersion set'
kind: implication
hypotheses: [pseudonormal, has-countable-dispersion-set]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_dispersion
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

Let $D$ be a countable dispersion set. Points in one class of
indistinguishable points form an indiscrete subspace. At most one
of them can lie outside $D$, as any two would form a connected
two-point subspace of the totally disconnected complement. Thus
each class is countable.

Consequently [the quotient is pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
For each closed point $p$ in the quotient and each closed set $F$ missing $p$,
pseudonormality gives disjoint open neighbourhoods of $p$ and $F$, since
$\{p\}$ is countable. $\blacksquare$
