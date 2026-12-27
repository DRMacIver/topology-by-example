---
name: 'Normal successors without complete normality'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.separation_criterion
---
## Statement

There is a [$\gamma\mathbb N$-space](../families/gamma-towers/index.md)
which fails complete normality but has a normal successor subspace
if and only if [an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).

## Proof

*Sufficiency.* The [sparse coloured chain](gamma-tower-sparse-construction.md)
has a nonnormal successor subspace, so its space cannot be
completely normal. In the
[construction of a normal successor subspace](gamma-tower-successor-q.md)
this same chain is stretched. Complete normality after stretching
would give [complete normality before stretching](../families/gamma-towers/results/stretch-separation.md).

*Necessity.* Use the [successor criterion](gamma-tower-successor-q.md). $\blacksquare$
