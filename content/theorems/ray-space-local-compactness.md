---
name: Local compactness of ray spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.finite, result.locally-compact]
  - [~result.weakly-locally-compact, result.locally-compact]
status: lean
lean: TopologyByExample.RaySpace.weaklyLocallyCompact_iff
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.RaySpace.locallyCompact_of_finite,
  TopologyByExample.RaySpace.weaklyLocallyCompact_iff.mp⟩
---
## Statement

A [ray space](../operators/ray-resolution.md) is
[locally compact](../properties/locally-compact.md) if the label set
is [finite](../properties/finite.md), or if the ray space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The [compact neighbourhood criterion](ray-space-compact-neighbourhoods.md)
only requires finitely many labels above any given label. This is
automatic for a finite label set. In the other case, the necessity
argument in that criterion uses just one compact neighbourhood at
each point, which weak local compactness supplies. $\blacksquare$
