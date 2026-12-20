---
name: Point stabilizers in non-$T_0$ spaces with infinitely many homeomorphisms
kind: implication
hypotheses: [~t0, ~finite-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_not_t0
---
## Statement

If a space fails [$T_0$](../properties/t0.md) and its
[homeomorphism group is infinite](../properties/finite-homeomorphism-group.md),
then all its [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md).

## Proof

A trivial stabilizer would force the space to have
[exactly two homeomorphisms](trivial-stabilizer-inseparable-pair.md).
$\blacksquare$
