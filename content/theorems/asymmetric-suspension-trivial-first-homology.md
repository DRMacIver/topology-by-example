---
name: "An asymmetric suspension has trivial first homology iff the space is path connected"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~arg1.path-connected, result.trivial-first-homology]
  - [~result.trivial-first-homology, arg1.path-connected]
status: lean
lean: TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff
lean_proof: "⟨TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff.mpr, TopologyByExample.DecoratedSuspension.trivialFirstHomologySpace_iff.mp⟩"
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has
[trivial first homology](../properties/trivial-first-homology.md) if and only if $X$ is
[path connected](../properties/path-connected.md).

## Proof

$S_{\mathrm{asym}}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, so
$H_1(S_{\mathrm{asym}}(X); \mathbb{Z}) \cong H_1(S(X); \mathbb{Z})$, which vanishes if and only if
$X$ is [path connected](two-pole-extension-trivial-first-homology.md). $\blacksquare$
