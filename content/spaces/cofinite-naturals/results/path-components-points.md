---
name: Path components are single points
status: lean
lean: TopologyByExample.CofiniteNat.pathComponent_eq_singleton
order: 5
---
## Statement

For every $x \in \mathbb{N}$, the only point joined to $x$ by a path is $x$
itself.

## Proof

The space is countable and [T₁](../t1.md), so this is the theorem that
[in a countable T₁ space only equal points are joined by a path](../../../theorems/countable-t1-paths-constant.md).
$\blacksquare$
