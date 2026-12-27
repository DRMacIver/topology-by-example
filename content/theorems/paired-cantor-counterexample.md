---
name: 'Countable paracompactness and a non-submetrizable diagonal example'
kind: general
concerns:
  properties: [separable, t2, completely-regular, first-countable, locally-countable, locally-compact, hereditarily-realcompact, ultranormal, countably-paracompact, countable-extent, gdelta-diagonal, submetrizable]
status: lean
lean: TopologyByExample.TwinPatches.separable_counterexample
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3(1) and Question 2.4(2), author copy p. 5'
    note: 'The theorem reports a separable example due to Buzyakova. The independent construction here answers the question with countable paracompactness, including the first countable and locally compact cases.'
---
## Statement

There exists a separable Tychonoff space $K$ with all of the
following properties.

* $K$ is first countable, locally countable and locally compact.
* $K$ is hereditarily realcompact, ultranormal and countably paracompact.
* $K$ has countable extent and a $G_\delta$ diagonal.
* $K$ is not submetrizable.

## Proof

Use the [paired sample closure](../spaces/paired-cantor-sample/index.md)
in the [scheduled system](../families/paired-cantor-patches/results/schedule.md).
The [marked points](../families/paired-cantor-patches/results/markers.md)
make it a separable closed carrier of cardinality $\mathfrak c$.
It is [Hausdorff](../families/paired-cantor-patches/values/t2.md)
with a [clopen base](../families/paired-cantor-patches/values/zero-dimensional.md), hence
[completely regular](zero-dimensional-implies-completely-regular.md).
The [compact countable patches](../families/paired-cantor-patches/results/sheets.md)
and their countable systems of cuts give the three local properties.
The [code map](../families/paired-cantor-patches/values/hereditarily-realcompact.md)
gives hereditary realcompactness.

The [exact selections](../families/paired-cantor-patches/results/doubling.md)
supply [ultranormality](../families/paired-cantor-patches/values/exact-ultranormal.md).
Richness gives [countable paracompactness](../families/paired-cantor-patches/values/rich-paracompact.md)
and [countable extent](../families/paired-cantor-patches/values/rich-extent.md).
The countably many code bits and the open union of the squares
of patches give the [$G_\delta$ diagonal](../families/paired-cantor-patches/values/gdelta-diagonal.md).

Every continuous map to a second countable Hausdorff space
[identifies two distinct twins](../families/paired-cantor-patches/results/coincidence.md).
A metrizable topology coarser than the given separable one
would be [separable](submetrizable-separable-implies-separable-compression.md),
hence second countable, a contradiction. $\blacksquare$
