---
name: A hyperconnected alternative for locally connected biconnected CDH spaces
kind: implication
hypotheses: [biconnected, countable-dense-homogeneous, locally-connected, ~compact-open-basis]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.ThinCDH.hyper
---
## Statement

A [locally connected](../properties/locally-connected.md)
[biconnected](../properties/biconnected.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space without a [compact open basis](../properties/compact-open-basis.md)
is [hyperconnected](../properties/hyperconnected.md).

## Proof

A point outside a closed connected set with at least two points
is isolated. Its component in the open complement is open by local
connectedness, and is a singleton by the
[disjoint connected sets criterion](disjoint-connected-subsets-of-biconnected.md).

Suppose $z$ is isolated. The space has at least two points and
$\{z\}$ cannot be dense, since a homeomorphism cannot take it
to a two-point set. It cannot be closed either, by connectedness.
Hence its closure is a proper connected set with at least two
points. There is another isolated point $w$ outside this closure.

Every nonisolated point belongs to the closure of every isolated
singleton by the first paragraph. Two distinct nonisolated points
$p,q$ would give the disjoint connected sets $\{p,z\}$ and $\{q,w\}$,
a contradiction. Hence at most one point is nonisolated. Every
neighbourhood of that point contains every isolated point and is
the whole space. The isolated singletons and, if necessary, the
whole space give a compact open basis, again a contradiction.

Thus there are no isolated points. In any nonempty open set take
a component. It is open, hence nondegenerate, and its closure
must be the whole space by the first paragraph. So every nonempty
open set is dense. $\blacksquare$
