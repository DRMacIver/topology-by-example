---
name: Collectionwise normality does not imply full T₄
kind: general
status: lean
lean: TopologyByExample.RudinDowker.collectionwiseNormal_not_fullyT4
---
## Statement

There is a collectionwise-normal space which is not fully T₄.

## Proof

[Rudin's space](../spaces/rudin-dowker-space/index.md) has
[disjoint open expansions for every discrete family](../spaces/rudin-dowker-space/results/collectionwise-normality.md).
It is not countably paracompact, as witnessed by its
[decreasing closed tails](../spaces/rudin-dowker-space/results/closed-tail-obstruction.md).
The full T₄ property would imply countable paracompactness, so it fails.
$\blacksquare$
