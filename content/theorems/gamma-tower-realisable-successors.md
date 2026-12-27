---
name: 'Least towers with a normal initial successor subspace'
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.GammaTowers.realisable_successor_criterion
---
## Statement

There is a [realisable chain](../families/gamma-towers/index.md)
with a normal successor subspace if and only if
[an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).

## Proof

*Sufficiency.* Stretch the [initial Franklin–Rajagopalan chain](gamma-tower-initial.md)
along [branches from the $Q$-set](gamma-tower-branches.md)
to obtain a [normal successor subspace](../families/gamma-towers/results/stretch-normal.md).
Since stretching [preserves hitting](../families/gamma-towers/results/stretch-hitting.md),
the [realisation criterion](../families/gamma-towers/results/realisable.md)
gives realisability of the new chain as well.

*Necessity.* Apply the [successor criterion](gamma-tower-successor-q.md). $\blacksquare$
