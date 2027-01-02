---
name: 'Separated closed classes give compact point closures in D-spaces'
kind: implication
hypotheses: [countable-closed-point-separation, van-douwen-d-space]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_vanDouwen
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

Given $x\in X$, assign $X$ to each point of $\overline{\{x\}}$
and its open complement to every other point. A closed discrete
kernel must meet the closure in order for the assigned sets to
cover $x$. Any point of the kernel is closed. Thus every point
specialises to a closed point.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
