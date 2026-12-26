---
name: Scattered and Artinian inputs for the ray space
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.scattered, result.k3-space]
  - [~arg1.artinian, result.k3-space]
  - [~arg1.t0, ~arg1.alexandrov, ~result.k3-space, arg1.scattered]
status: lean
lean: TopologyByExample.RaySpace.kThree_iff_scattered
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.RaySpace.kThree_of_scattered,
  fun h ↦ by let := h; exact TopologyByExample.RaySpace.kThree_of_artinian,
  fun _ _ ↦ (TopologyByExample.RaySpace.kThree_iff_scattered (X := X)).mp⟩
---
## Statement

If $X$ is [scattered](../properties/scattered.md) or
[Artinian](../properties/artinian.md), its
[ray space](../operators/ray-resolution.md) is a
[$k_3$-space](../properties/k3-space.md).
For [Alexandrov](../properties/alexandrov.md)
[$T_0$](../properties/t0.md) inputs the ray space is a $k_3$-space
if and only if $X$ is scattered.

## Proof

*Scattered or Artinian inputs.* By the
[chain criterion](ray-space-compact-tests.md), it suffices to rule
out an infinite strictly increasing sequence of labels. Its range
would have no isolated point, since any neighbourhood of a term
contains the next term. This contradicts scatteredness. Also the
open complements of the point closures would form a strictly
decreasing sequence of open sets, contradicting the Artinian
condition.

*Recovering scatteredness.* Under the $k_3$ condition every nonempty
set of labels contains a maximal label $p$, again by the chain
criterion. For an Alexandrov $T_0$ input the smallest open
neighbourhood of $p$ is its principal upper set. Thus $p$ is
isolated in the given set. $\blacksquare$
