---
name: P-points and nondiscrete extremally disconnected spaces of countable fan tightness
kind: general
concerns: {properties: [t2, discrete, extremally-disconnected, countable-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.existence
---
## Statement

There is a nondiscrete [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if there is a [P-point](single-ultrafilter-fan-tightness.md)
on $\mathbb N$.

## Proof

In such a space, a nonisolated point supplies the required ultrafilter
by the [local characterization](extremally-disconnected-fan-ultrafilter-neighbourhoods.md).
Conversely the [single ultrafilter space](../spaces/single-ultrafilter/index.md)
of a P-point is Hausdorff since the ultrafilter is free, and its
extra point is nonisolated. The natural numbers are isolated,
so the same characterization applies. $\blacksquare$
