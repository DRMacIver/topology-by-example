---
name: Commuting homeomorphisms of a non-$T_0$ space with a trivial stabilizer
kind: implication
hypotheses: [~t0, ~nontrivial-point-stabilizers]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.PointStabilizers.abelian_of_not_t0
---
## Statement

If a space fails [$T_0$](../properties/t0.md) and some point has
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md),
then its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).

## Proof

There is [only one nonidentity homeomorphism](trivial-stabilizer-inseparable-pair.md),
so any two homeomorphisms commute. $\blacksquare$
