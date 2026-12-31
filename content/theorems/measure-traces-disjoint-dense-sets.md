---
name: 'Continuum many disjoint dense sets in a measure refinement'
kind: general
concerns:
  properties: [omega-resolvable, closed-discrete-continuum, weight-at-most-c]
status: lean
lean: TopologyByExample.MeasureInterval.large_open_resolvable
---
## Statement

In the [measure refinement](measure-traces-closures.md) of a
Lebesgue measurable set of positive finite measure, every nonempty
open set contains a set of size $\mathfrak c$ which is
[closed and discrete](../properties/closed-discrete-continuum.md) in the whole space.
There are $\mathfrak c$ pairwise disjoint dense sets.

## Proof

Any nonempty open set $U$ is
[measurable on the line](measure-traces-measurable-subspaces.md)
and has [positive measure](measure-traces-null.md).
It contains a Borel subset of positive measure and hence a
[null subset of size $\mathfrak c$](standard-borel-null-continuum.md).
That subset is closed and discrete even in the whole refinement.
Thus every nonempty open set has size $\mathfrak c$.
The [clopen base bound](measure-traces-clopen-algebra.md)
and the [disjoint dense sets theorem](pi-weight-disjoint-dense-sets.md)
apply with $\kappa=\mathfrak c$. $\blacksquare$
