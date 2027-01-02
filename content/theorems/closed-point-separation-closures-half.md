---
name: 'Separated closed classes give compact point closures in $T_{1/2}$ spaces'
kind: implication
hypotheses: [countable-closed-point-separation, t-half]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_half
---
## Statement

Let $X$ be a [$T_{1/2}$ space](../properties/t-half.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

If $x$ is not closed, take $y\ne x$ in $\overline{\{x\}}$.
Then $\{y\}$ cannot be open, since every neighbourhood of $y$
contains $x$. Thus $y$ is closed, and every point specialises to
a closed point.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
