---
name: Point stabilizers in Artinian spaces with infinitely many homeomorphisms
kind: implication
hypotheses: [artinian, ~finite-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.ArtinianSpace.nontrivial_stabilizers
---
## Statement

If an [Artinian space](../properties/artinian.md) has
[infinitely many homeomorphisms](../properties/finite-homeomorphism-group.md),
then all its [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md).

## Proof

The [non-$T_0$ case](non-t0-infinite-group-point-stabilizers.md) holds
without the Artinian hypothesis. In a [$T_0$ space](../properties/t0.md),
topologically indistinguishable points coincide, so
[each orbit is finite](artinian-orbit-indistinguishability-classes.md).
For any point $x$, two distinct homeomorphisms $f,g$ must therefore send
$x$ to the same point. Then $g^{-1} \circ f$ fixes $x$ and differs from
the identity. $\blacksquare$
