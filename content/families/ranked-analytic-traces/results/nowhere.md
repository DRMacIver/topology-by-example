---
name: 'The copies are nowhere dense'
order: 5
status: lean
lean: TopologyByExample.RankedTrace.Motion.nowhere
---
## Statement

Every $g[K]$ is compact and nowhere dense in the ordinary line.

## Proof

Compactness follows from [continuity of the code](code.md).
If $g[K]$ contained a nonempty open interval, a small nonzero
translation of this copy would overlap it on a nonempty open interval,
contradicting [finite intersection](intersections.md). $\blacksquare$
