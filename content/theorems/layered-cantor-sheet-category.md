---
name: Layered Cantor sheets are meagre in themselves
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~result.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.isMeagre_univ
lean_proof: "fun h ↦ h (TopologyByExample.Sheet.isMeagre_univ (X := X) (P := ℕ → Bool))"
---
## Statement

The [layered Cantor sheet](../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ over a nonempty space $X$ is not of the [second category](../properties/second-category.md).

## Proof

The set of all points $(x,p)$ with $\ell(p)<n$ is in $\mathcal J$, so it is closed. It has empty interior, because no member of $\mathcal J$ contains a nonempty set $U\setminus E$ with $U$ open in the product and $E\in\mathcal J$. So $\Sigma_C^{\ast}(X)$ is the union of countably many nowhere dense sets. $\blacksquare$
