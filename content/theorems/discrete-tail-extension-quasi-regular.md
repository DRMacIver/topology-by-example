---
name: Quasi-regularity of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
clauses:
  - [result.quasi-regular]
status: lean
lean: TopologyByExample.DiscreteTailExtension.quasiRegular
---
## Statement

Every [discrete tail extension](../operators/discrete-tail-extension.md)
is [quasi-regular](../properties/quasi-regular.md).

## Proof

Every nonempty open set contains a leaf, since the leaves over any
root converge to that root. Each leaf singleton is open and closed,
so its closure is contained in the given open set. $\blacksquare$
