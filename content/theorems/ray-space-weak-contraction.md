---
name: Nonempty arc connected ray spaces are weakly contractible
kind: transfer
operator: ray-resolution
clauses:
  - [~result.arc-connected, arg1.empty-space-property, result.weakly-contractible]
status: lean
lean: TopologyByExample.RaySpace.weakContractible_of_arc
lean_proof: >-
  fun h ↦ by let := h; rcases isEmpty_or_nonempty X with e | e;
  exact Or.inl e; exact Or.inr TopologyByExample.RaySpace.weakContractible_of_arc
---
## Statement

If $X$ is nonempty and its
[ray space](../operators/ray-resolution.md) is
[arc connected](../properties/arc-connected.md), then the
ray space is [weakly contractible](../properties/weakly-contractible.md).

## Proof

The ray space is nonempty. Every continuous map into it from
a compact space has compact image. This image lies in a
[contractible open set](ray-space-compact-cones.md). Composing
with the contraction gives a homotopy to a constant map.
In particular this holds for every sphere, including $S^0$.
$\blacksquare$
