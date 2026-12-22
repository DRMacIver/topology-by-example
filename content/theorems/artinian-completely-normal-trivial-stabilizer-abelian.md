---
name: A trivial point stabilizer forces commutativity in a completely normal Artinian space
kind: implication
hypotheses: [artinian, completely-normal, ~nontrivial-point-stabilizers]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ArtinianSpace.abelian_of_trivial_stabilizer
---
## Statement

If a [completely normal](../properties/completely-normal.md)
[Artinian space](../properties/artinian.md) has a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md),
its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).

## Proof

The [non-$T_0$ case](non-t0-trivial-stabilizer-abelian.md) holds
without the other topological assumptions. Suppose the space is
[$T_0$](../properties/t0.md) and $x$ has trivial stabilizer. For every
homeomorphism $h$ there is a
[homeomorphism $f$ with $f(x)=h(x)$ and $f^2=\mathrm{id}$](artinian-completely-normal-orbit-involution.md).
Since $f^{-1} \circ h$ fixes $x$, it is the identity, so $h=f$.

Every homeomorphism therefore equals its own inverse. For any two such
maps $g,h$ we get
$g \circ h=(g \circ h)^{-1}=h^{-1} \circ g^{-1}=h \circ g$.
$\blacksquare$
