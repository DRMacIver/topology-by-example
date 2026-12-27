---
name: 'The $Q$-set criterion for normal successor subspaces'
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.GammaTowers.successor_criterion
---
## Statement

There is a [$\gamma\mathbb N$-space](../families/gamma-towers/index.md)
with a normal successor subspace if and only if
[an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).

## Proof

*Sufficiency.* [Stretch](../families/gamma-towers/results/stretch.md)
the [sparse coloured chain](gamma-tower-sparse-construction.md)
using the [branches supplied by a $Q$-set](gamma-tower-branches.md).
The [successor subspace is normal](../families/gamma-towers/results/stretch-normal.md).

*Necessity.* The [increment family](../families/gamma-towers/results/successor-q.md)
gives an uncountable $Q$-set. $\blacksquare$
