---
name: Nondiscrete extremally disconnected Hausdorff spaces of countable fan tightness exist exactly when P-points exist
kind: general
concerns: {properties: [t2, discrete, extremally-disconnected, countable-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.existence
references:
  - source: arhangelskii-bella-fan-tightness
    locator: Proposition 2, p. 567
    note: For the spaces obtained from P-points.
---
## Statement

There is a nondiscrete [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if there is a [P-point](../glossary/p-point.md)
on $\mathbb N$.

## Proof

In such a space, a nonisolated point supplies the required ultrafilter
by the [local characterisation](extremally-disconnected-fan-ultrafilter-neighbourhoods.md).
Conversely the [single ultrafilter space](../spaces/single-ultrafilter/index.md)
of a P-point is Hausdorff since the ultrafilter is free, and its
extra point is nonisolated. The natural numbers are isolated,
so the same characterisation applies. $\blacksquare$
