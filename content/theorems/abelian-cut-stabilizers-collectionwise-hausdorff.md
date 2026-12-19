---
name: Point stabilizers at a cut under collectionwise Hausdorffness
kind: implication
hypotheses: [locally-connected, path-connected, t0, collectionwise-hausdorff, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.CutStabilizers.of_separates
lean_proof: >-
  TopologyByExample.CutStabilizers.of_separates
  TopologyByExample.OrbitIntervals.separates_of_collectionwiseHausdorff
---
## Statement

Suppose $X$ is [locally connected](../properties/locally-connected.md),
[path connected](../properties/path-connected.md),
[nowhere locally compact](../properties/nowhere-locally-compact.md),
[$T_0$](../properties/t0.md) and [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ has [a cut point](../properties/has-cut-point.md) and its
homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Under these hypotheses every homeomorphism
[fixes every cut point](collectionwise-hausdorff-finite-orbits-abelian-moving-cut.md).
An isolated point would have a compact singleton neighbourhood.
Thus the [fixed cut point argument](fixed-cut-point-stabilizers.md)
applies. $\blacksquare$
