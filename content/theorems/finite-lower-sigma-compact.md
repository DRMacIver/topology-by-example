---
name: "σ-compact finite lower Vietoris hyperspaces"
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.t2, ~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.FiniteLower.sigmaCompact
lean_proof: "⟨fun _ ↦ TopologyByExample.FiniteLower.sigmaCompact, fun _ _ ↦ TopologyByExample.FiniteLower.sigmaCompact_of_extension⟩"
---
## Statement

If $X$ is [σ-compact](../properties/sigma-compact.md), then so is its
[finite lower Vietoris hyperspace](../operators/finite-lower.md).
The converse holds when $X$ is [Hausdorff](../properties/t2.md).

## Proof

For compact $K\subseteq X$, the hit set $H(K)$ is compact.
Indeed, the singletons from $K$ form a compact set by
[continuity of the singleton map](finite-lower-frechet-urysohn.md).
Open sets covering those singletons also cover $H(K)$, since they
are upward closed under inclusion. Apply this to each member of a
countable compact cover of $X$.

For the converse, in the Hausdorff case the singletons form a
[closed copy of $X$](finite-lower-weakly-locally-compact.md).
Intersect a countable compact cover with this closed subspace. $\blacksquare$
