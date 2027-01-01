---
name: 'Ultraconnectedness from hyperconnectedness and separation in the quotient'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, hyperconnected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.ultra_of_hyper
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space $X$ with
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
is [ultraconnected](../properties/ultraconnected.md).

## Proof

Let $q:X\to Q$ denote the quotient map. As $Q$ has
[compact point closures](kolmogorov-quotient-compact-point-closures.md),
every point of $Q$ [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Choose closed specialisations of $q(x)$ and $q(y)$. If they differed,
disjoint neighbourhoods of the two closed points would pull back
to disjoint open neighbourhoods of $x$ and $y$. Thus the chosen points
agree. Any representative of the common point belongs to both
$\overline{\{x\}}$ and $\overline{\{y\}}$, since all open sets of
$X$ are preimages of open sets of $Q$. $\blacksquare$
