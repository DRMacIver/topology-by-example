---
name: Iliadis absolutes preserve sigma-compactness and non-compactness
kind: transfer
operator: iliadis-absolute
clauses:
  - [~arg1.sigma-compact, result.sigma-compact]
  - [~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.IliadisAbsolute.sigmaCompactSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.IliadisAbsolute.sigmaCompactSpace, fun h ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.IliadisAbsolute.not_compactSpace hnc h⟩"
---
## Statement

If $X$ is [$\sigma$-compact](../properties/sigma-compact.md), then its [Iliadis absolute](../operators/iliadis-absolute.md) $E(X)$ is $\sigma$-compact. If $E(X)$ is [compact](../properties/compact.md), then $X$ is compact.

## Proof

Because $E(X)$ is a closed subset of $X \times S(\mathrm{RO}(X))$ and $S(\mathrm{RO}(X))$ is compact, the preimage $\pi^{-1}(K)$ of any compact subset $K \subseteq X$ is a closed subset of $K \times S(\mathrm{RO}(X))$ and therefore compact. Pulling back a countable compact cover of $X$ gives a countable compact cover of $E(X)$. Conversely, $\pi : E(X) \to X$ is a continuous surjection, so compactness of $E(X)$ implies compactness of $X$. $\blacksquare$
