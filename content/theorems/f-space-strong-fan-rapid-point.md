---
name: A nondiscrete completely regular Hausdorff F-space of countable strong fan tightness yields a rapid P-point
kind: general
concerns: {properties: [t2, completely-regular, f-space, discrete, countable-strong-fan-tightness]}
status: lean
lean: TopologyByExample.TipExtension.necessary
---
## Statement

Suppose a nondiscrete [completely regular](../properties/completely-regular.md)
[Hausdorff](../properties/t2.md) [F-space](../properties/f-space.md)
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).
Then there exists a free [rapid P-point](single-ultrafilter-strong-fan-tightness.md) ultrafilter on $\mathbb N$.

## Proof

The selection hypothesis implies
[countable fan tightness](countable-strong-fan-tightness-implies-countable-fan-tightness.md)
and hence [countable tightness](countable-fan-tightness-implies-countable-tightness.md).
Consequently the space is
[extremally disconnected](countably-tight-completely-regular-f-space-extremally-disconnected.md).
At any nonisolated point, the
[local characterization](extremally-disconnected-strong-fan-ultrafilter-neighbourhoods.md)
now gives the required ultrafilter. $\blacksquare$
