---
name: "An $S_3$-decorated suspension has trivial first homology iff the space is path connected"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~arg1.path-connected, result.trivial-first-homology]
  - [~result.trivial-first-homology, arg1.path-connected]
status: lean
lean: TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff
lean_proof: "⟨TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff.mpr, TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff.mp⟩"
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has
[trivial first homology](../properties/trivial-first-homology.md) if and only if $X$ is
[path connected](../properties/path-connected.md).

## Proof

$S_{S_3}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, so
$H_1(S_{S_3}(X); \mathbb{Z}) \cong H_1(S(X); \mathbb{Z})$, which vanishes if and only if
$X$ is [path connected](two-pole-extension-trivial-first-homology.md). $\blacksquare$
