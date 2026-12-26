---
name: σ-compactness of a ray space
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.countable, result.sigma-compact]
  - [~result.sigma-compact, arg1.countable]
status: lean
lean: TopologyByExample.RaySpace.sigmaCompact_iff
lean_proof: >-
  ⟨TopologyByExample.RaySpace.sigmaCompact_iff.mpr,
  TopologyByExample.RaySpace.sigmaCompact_iff.mp⟩
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ is
[$\sigma$-compact](../properties/sigma-compact.md) if and only
if $X$ is [countable](../properties/countable.md).

## Proof

*From a countable input.* On each ray the compact intervals
$[1/n,n]$ for $n\geq1$ cover the ray. Taking all these intervals
on all the rays gives a countable compact cover.

*From a countable compact cover.* Each compact member meets
[countably many rays](ray-space-label-support.md). Their union
meets every ray, so the set of labels is countable. $\blacksquare$
