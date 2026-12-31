---
name: Nondiscrete extremally disconnected Hausdorff spaces of countable strong fan tightness exist exactly when rapid P-points exist
kind: general
concerns: {properties: [t2, discrete, extremally-disconnected, countable-strong-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.strong_existence
---
## Statement

There is a nondiscrete [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if there is a [rapid P-point](single-ultrafilter-strong-fan-tightness.md)
on $\mathbb N$.

## Proof

In such a space, a nonisolated point supplies the required ultrafilter
by the [local characterisation](extremally-disconnected-strong-fan-ultrafilter-neighbourhoods.md).
Conversely the [single ultrafilter space](../spaces/single-ultrafilter/index.md)
of a rapid P-point is Hausdorff since the ultrafilter is free, and its
extra point is nonisolated. The natural numbers are isolated,
so the same characterisation applies. $\blacksquare$
