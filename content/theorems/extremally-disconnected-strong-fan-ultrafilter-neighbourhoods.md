---
name: Rapid P-point neighbourhoods characterise countable strong fan tightness in extremally disconnected Hausdorff spaces
kind: general
concerns: {properties: [t2, extremally-disconnected, countable-strong-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.strong_local_iff
---
## Statement

A [Hausdorff](../properties/t2.md) space is
[extremally disconnected](../properties/extremally-disconnected.md)
and has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if each nonisolated point has an open neighbourhood
homeomorphic to the [single ultrafilter space](../spaces/single-ultrafilter/index.md)
of a [rapid P-point](single-ultrafilter-strong-fan-tightness.md),
with that point corresponding to the extra point.

## Proof

Strong fan tightness
[implies fan tightness](countable-strong-fan-tightness-implies-countable-fan-tightness.md),
giving the
[open ultrafilter neighbourhoods](extremally-disconnected-fan-ultrafilter-neighbourhoods.md).
The strong selection rule
[passes to subspaces](fan-tightness-hereditary.md), hence the corresponding
ultrafilters are [rapid P-points](single-ultrafilter-strong-fan-tightness.md).
Conversely those neighbourhoods have the strong selection rule
and are extremally disconnected. As in the finite selection case
both properties are local. $\blacksquare$
