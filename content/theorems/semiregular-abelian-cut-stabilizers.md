---
name: Point stabilizers at a cut under semiregularity and local path connectedness
kind: implication
hypotheses: [locally-path-connected, semiregular, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.OrbitIntervals.stabilizers_of_semiregular
---
## Statement

Suppose $X$ is [locally path connected](../properties/locally-path-connected.md),
[semiregular](../properties/semiregular.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md).
Suppose its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has a [cut point](../properties/has-cut-point.md), it has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Under these hypotheses every homeomorphism
[fixes every cut point](semiregular-abelian-finite-orbits-cut.md).
There are no isolated points because an open singleton would be
a compact neighbourhood. Thus the
[fixed cut point argument](fixed-cut-point-stabilizers.md)
applies. $\blacksquare$
