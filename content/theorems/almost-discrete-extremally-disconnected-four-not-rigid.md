---
name: 'Nonrigidity of almost discrete extremally disconnected spaces with at least four points'
kind: implication
hypotheses: [almost-discrete, extremally-disconnected, at-least-four-points]
conclusion: ~rigid
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.not_rigid
---
## Statement

An [almost discrete](../properties/almost-discrete.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
with [at least four points](../properties/at-least-four-points.md) cannot
be [rigid](../properties/rigid.md).

## Proof

Let $p$ be the sole nonisolated point. If an isolated point has a nonclosed
singleton, its closure must contain $p$, since no other isolated point
can belong to the closure. In an extremally disconnected space disjoint
open sets have disjoint closures. Indeed, the closure of one open set
misses the other and is itself open, so it misses the other's closure too.

Thus at most one isolated point has a nonclosed singleton. Of the at least
three isolated points, at least two have clopen singletons. Exchanging
them and fixing every other point gives a nonidentity homeomorphism.
$\blacksquare$
