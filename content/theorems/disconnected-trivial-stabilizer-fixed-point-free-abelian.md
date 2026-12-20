---
name: Commuting homeomorphisms on a disconnected space with a trivial point stabilizer
kind: implication
hypotheses: [~connected, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.PointStabilizers.abelian_of_not_hfpp
---
## Statement

Suppose $X$ is [disconnected](../properties/connected.md), a point has
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and there is a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
Then the [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).

## Proof

Let $x$ have trivial stabilizer and choose a nonempty clopen set $U$
missing $x$. A fixed-point-free homeomorphism $g$ takes $U$ off itself,
since $U$ [meets each orbit at most once](trivial-stabilizer-clopen-orbit-intersection.md).
Exchanging $U$ and $g[U]$ by $g$ and $g^{-1}$ and fixing the complement
gives a nonidentity homeomorphism. It must move $x$, so $x\in g[U]$.

Thus $g^{-1}$ moves $x$ into $U$. By the
[clopen partition argument](trivial-stabilizer-crossing-clopen.md)
the only homeomorphisms are $g^{-1}$ and the identity. They commute.
$\blacksquare$
