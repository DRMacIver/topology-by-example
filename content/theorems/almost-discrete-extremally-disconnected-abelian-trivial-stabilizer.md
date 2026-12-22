---
name: 'A trivial stabilizer in an almost discrete extremally disconnected space'
kind: implication
hypotheses: [almost-discrete, extremally-disconnected, abelian-homeomorphism-group]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.trivial_stabilizer
---
## Statement

If an [almost discrete](../properties/almost-discrete.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
some point has a [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Every homeomorphism fixes the unique nonisolated point. It also fixes
any isolated point whose singleton is not closed, since there is
[at most one such point](almost-discrete-extremally-disconnected-four-not-rigid.md).
Only points with clopen singletons can move.

If there were three clopen singletons, the transpositions of the first
with each of the other two would be noncommuting homeomorphisms.
Thus the only possible nonidentity homeomorphism interchanges two
points. Either of those points has trivial stabilizer. If every
homeomorphism is the identity, any point will do. $\blacksquare$
