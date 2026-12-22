---
name: "Permutations in the countable single-point indiscrete blow-up"
kind: transfer
operator: single-point-countable-blowup
clauses:
  - [~result.countable-homeomorphism-group]
  - [~result.abelian-homeomorphism-group]
  - [~result.torsion-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteHomeo.blowUp_infinite_actions
---
## Statement

For nonempty $X$, the homeomorphism group of the [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ is [uncountable](../properties/countable-homeomorphism-group.md), is [nonabelian](../properties/abelian-homeomorphism-group.md) and contains an [element of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

The points over the blown-up point lie in the same open sets, so every permutation of them, extended by the identity elsewhere, is a homeomorphism. There are infinitely many such points. Hence there are uncountably many such permutations, two transpositions sharing one point do not commute, and translation on a copy of the integers among these points has infinite order. $\blacksquare$
