---
name: Path components are single points
status: lean
lean: TopologyByExample.CofiniteTopology.pathComponent_eq_singleton
when: [countable]
order: 8
---
## Statement

Let $X$ be countable. For every $x \in X$, the only point joined to $x$ by a path
is $x$ itself.

## Proof

The space is countable and [T₁](../values/t1.md), so the claim is a case of the
theorem that
[in a countable T₁ space only equal points are joined by a path](../../../theorems/countable-t1-paths-constant.md).
$\blacksquare$
