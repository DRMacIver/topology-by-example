---
name: Iliadis absolutes of regular Hausdorff spaces are regular, Hausdorff, and extremally disconnected
kind: transfer
operator: iliadis-absolute
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.t2, ~arg1.regular, result.regular]
  - [~arg1.t2, ~arg1.regular, result.extremally-disconnected]
status: lean
lean: TopologyByExample.IliadisAbsolute.extremallyDisconnected
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ TopologyByExample.IliadisAbsolute.regularSpace, fun _ _ ↦ TopologyByExample.IliadisAbsolute.extremallyDisconnected⟩"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), then its [Iliadis absolute](../operators/iliadis-absolute.md) $E(X)$ is Hausdorff. If $X$ is also [regular](../properties/regular.md), then $E(X)$ is regular and [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Because $E(X)$ is a subspace of $X \times S(\mathrm{RO}(X))$ and $S(\mathrm{RO}(X))$ is Hausdorff, $E(X)$ is Hausdorff whenever $X$ is. When $X$ is regular and Hausdorff, the second-coordinate map $E(X) \to S(\mathrm{RO}(X))$ is a dense topological embedding into a compact Hausdorff space, so $E(X)$ is regular. For any open $U \subseteq E(X)$, taking the supremum $b \in \mathrm{RO}(X)$ of those regular open sets whose clopen preimages lie in $U$ gives $\overline{U} = \tau^{-1}(\mathrm{clopen}(b))$, which is open; hence $E(X)$ is extremally disconnected. $\blacksquare$
