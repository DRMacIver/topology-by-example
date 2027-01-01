---
name: 'Ultraconnectedness in countable σ-connected spaces with separation in the quotient'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, countable, sigma-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.ultra_of_sigma
---
## Statement

A [countable](../properties/countable.md)
[σ-connected](../properties/sigma-connected.md) space $X$ with
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
is [ultraconnected](../properties/ultraconnected.md).

## Proof

Let $q:X\to Q$ denote the quotient map. As $Q$ has
[compact point closures](kolmogorov-quotient-compact-point-closures.md),
every point of $Q$ [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Write $p(x)$ for the closed specialisation of $q(x)$. This is unique
since distinct closed points of $Q$ have disjoint open neighbourhoods.

The fibres of $p$ are closed. Indeed, if $p(x)\ne y$ with $y$ closed,
separate them by disjoint open sets. The preimage of the first under
$q$ contains $x$, and the preimage of the second contains the whole
fibre over $y$. Since $X$ is countable, there are only countably many
nonempty fibres. By σ-connectedness there is at most one. Thus for
any two points of $X$, every representative of their common value
under $p$ belongs to both point closures. $\blacksquare$
