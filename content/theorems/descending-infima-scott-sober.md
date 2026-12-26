---
name: Scott sobriety from infima of decreasing sequences
kind: general
concerns:
  properties: [core-compact, scott, d-space, sober]
status: lean
lean: TopologyByExample.CoherentScott.HasDescendingInfs.soberSpace
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md). Suppose that every decreasing
sequence bounded below in the [specialisation order](../glossary/specialisation-preorder.md)
has a greatest lower bound. Then $X$ is [sober](../properties/sober.md).

## Proof

In the [increasing sequence argument](coherent-scott-chains.md), the
finite choices in the array use only the Scott topology and core
compactness. Each column is decreasing and has a lower bound in
the required open set. Coherence enters only to produce its infimum.
Here the infimum exists by hypothesis. Being above that lower bound,
it belongs to the same open set. As before, the infima form an
increasing sequence.

Consequently [intersections of successively smaller open sets](coherent-core-compact-scott-d-space-implies-locally-compact.md)
still supply compact neighbourhoods. The [construction of a dense directed subset](coherent-core-compact-scott-d-space-implies-sober.md)
of each irreducible closed set uses just these neighbourhoods, the
finite choices and the increasing sequence argument. Its supremum is
the required generic point. $\blacksquare$
