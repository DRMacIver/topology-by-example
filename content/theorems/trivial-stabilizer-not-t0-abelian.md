---
name: Commutativity of the homeomorphism group for a non-T₀ space with a trivial point stabilizer
kind: implication
hypotheses: [~nontrivial-point-stabilizers, ~t0]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.PointStabilizers.abelian_of_not_t0
---
## Statement

If $X$ fails to be [T₀](../properties/t0.md) and has a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md),
then its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).

## Proof

The [proof of finiteness](trivial-stabilizer-not-t0-finite.md) shows that
the group consists of the identity and a single transposition.
These commute. $\blacksquare$
