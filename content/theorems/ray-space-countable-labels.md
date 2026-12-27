---
name: Countability of the labels of a ray space
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.countable, result.second-countable]
  - [~result.second-countable, arg1.countable]
  - [~arg1.countable, result.lindelof]
  - [~result.lindelof, arg1.countable]
status: lean
lean: TopologyByExample.RaySpace.secondCountable_iff
lean_proof: >-
  ⟨TopologyByExample.RaySpace.secondCountable_iff.mpr,
  TopologyByExample.RaySpace.secondCountable_iff.mp,
  TopologyByExample.RaySpace.lindelof_iff.mpr,
  TopologyByExample.RaySpace.lindelof_iff.mp⟩
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ is
[second countable](../properties/second-countable.md) if and only
if $X$ is [countable](../properties/countable.md). The same criterion
characterises [Lindelöfness](../properties/lindelof.md) of $R(X)$.

## Proof

*Countably many labels suffice.* Take all the
[basic sets with rational parameters](ray-space-local-bases.md)
for all labels. This gives a countable base, which also implies
[Lindelöfness](second-countable-implies-lindelof.md).

*Lindelöfness forces countably many labels.* Fix a positive height
$r$. The set of points at height $r$ is closed, since a point off
this level has a basic neighbourhood with central interval missing
$r$ and bound $r$. It is also discrete, since a basic neighbourhood
with bound $r$ meets this level in at most one point. A closed
discrete subspace of a Lindelöf space is countable, and this one
meets every ray. The same conclusion follows from second
countability by Lindelöfness. $\blacksquare$
