---
name: Countably many homeomorphisms of a countable space with a trivial point stabilizer
kind: implication
hypotheses: [countable, ~nontrivial-point-stabilizers]
conclusion: countable-homeomorphism-group
status: lean
lean: TopologyByExample.PointStabilizers.countable_of_trivial
---
## Statement

Every [countable](../properties/countable.md) space with a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md).

## Proof

Choose a point $x$ with trivial stabilizer. If $f(x)=g(x)$, then
$g^{-1}f$ fixes $x$ and hence is the identity. Thus $f\mapsto f(x)$
injects the homeomorphism group into a countable set. $\blacksquare$
