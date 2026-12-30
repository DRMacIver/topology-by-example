---
name: Countable paracompactness from common closure points
kind: general
concerns: {properties: [countably-paracompact, second-countable, zero-dimensional]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.countably_paracompact
---
## Statement

Let $e:X\to Y$ be a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces, where $Y$ is
[second countable](../properties/second-countable.md). Suppose $e$ satisfies
the [common closure condition](common-closure-countable-intersections.md).
Then $X$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

The [disjoint open refinement](common-closure-clopen-partitions.md)
of a countable open cover is locally finite. The piece containing a
point is a neighbourhood meeting only that piece. $\blacksquare$
