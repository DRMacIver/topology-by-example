---
name: Point stabilizers at a cut under strong connectedness
kind: implication
hypotheses: [strongly-connected, abelian-homeomorphism-group, finitely-many-orbits, has-cut-point, ~has-isolated-point]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.OrbitIntervals.stabilizers_of_stronglyConnected
---
## Statement

Suppose $X$ is [strongly connected](../properties/strongly-connected.md)
with [a cut point](../properties/has-cut-point.md) and
[no isolated points](../properties/has-isolated-point.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md), then $X$
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Under these hypotheses every homeomorphism
[fixes every cut point](strongly-connected-abelian-finite-orbits-cut.md).
Choose any cut point and apply the
[fixed cut point theorem](fixed-cut-point-stabilizers.md).
$\blacksquare$
