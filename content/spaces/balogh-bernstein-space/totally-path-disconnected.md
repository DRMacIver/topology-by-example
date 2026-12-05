---
value: true
status: lean
lean: instance
---
## Proof

A path meeting the interior of an edge is locally constant wherever it takes that value, because a sufficiently small interval of parameters maps into the edge interior and [every path in the edge is constant](../bernstein-connected-set/totally-path-disconnected.md). The inverse image of this value is also closed by [Hausdorffness](t2.md), so it is the whole parameter interval. A path avoiding all edge interiors lies in the closed vertex subspace, which is [scattered](../balogh-dowker/scattered.md) and [Hausdorff](../balogh-dowker/t2.md) and therefore totally disconnected. $\blacksquare$
