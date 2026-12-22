---
name: Nowhere local compactness of a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.nowhere-locally-compact, arg2.nowhere-locally-compact]
  - [~arg2.nowhere-locally-compact, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.BernsteinExtension.nowhereLocallyCompactSpace_iff
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.nowhereLocallyCompactSpace_iff.mp,
  TopologyByExample.BernsteinExtension.nowhereLocallyCompactSpace_iff.mpr⟩
---
## Statement

If $N$ is nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) if and only if $N$ is.

## Proof

The copies of $N$ are clopen. So a compact subset of a copy with nonempty interior in the copy has nonempty interior in the
extension.

Conversely, let $K$ be a compact subset of the extension with nonempty interior $U$. If $U$ contains a point of $X$, it contains a
whole shared copy of $N$. So $U$ meets some copy $N_j$. The set $K\cap N_j$ is compact, since $N_j$ is closed, and it contains the
nonempty open set $U\cap N_j$. So $N$ is not nowhere locally compact. $\blacksquare$
