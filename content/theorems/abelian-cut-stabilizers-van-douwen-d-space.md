---
name: Point stabilizers at a cut under countable paracompactness and the D-space property
kind: implication
hypotheses: [locally-connected, path-connected, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact, countably-paracompact, van-douwen-d-space]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.CutStabilizers.of_compactClosure
lean_proof: >-
  TopologyByExample.CutStabilizers.of_compactClosure
  (fun _ hk ↦ TopologyByExample.CountablyParacompactSpace.compactClosure_of_dSpace h8 hk)
---
## Statement

Suppose $X$ is [locally connected](../properties/locally-connected.md),
[path connected](../properties/path-connected.md),
[nowhere locally compact](../properties/nowhere-locally-compact.md),
[countably paracompact](../properties/countably-paracompact.md) and [a D-space](../properties/van-douwen-d-space.md).
If $X$ has [a cut point](../properties/has-cut-point.md) and its
homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Under these hypotheses every homeomorphism
[fixes every cut point](abelian-finite-orbits-cut-countably-paracompact-van-douwen-d-space.md).
An isolated point would have a compact singleton neighbourhood.
Thus the [fixed cut point argument](fixed-cut-point-stabilizers.md)
applies. $\blacksquare$
