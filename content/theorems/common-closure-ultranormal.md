---
name: Ultranormality from common closure points
kind: general
concerns: {properties: [ultranormal, second-countable, zero-dimensional]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.ultranormal
---
## Statement

Let $e:X\to Y$ be a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces, where $Y$ is
[second countable](../properties/second-countable.md). Suppose $e$ satisfies
the [common closure condition](common-closure-countable-intersections.md).
Then $X$ is [ultranormal](../properties/ultranormal.md).

## Proof

For disjoint closed $A,B$ take a [clopen partition](common-closure-clopen-partitions.md)
refining the cover by their complements. The union of all pieces
missing $B$ contains $A$. It is clopen since its complement is the
union of the remaining pieces. $\blacksquare$
