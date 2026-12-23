---
name: Pseudocompactness and the countable chain condition in layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [~arg1.pseudocompact, result.pseudocompact]
  - [~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~result.extremally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.pseudocompactSpace_iff
lean_proof: "⟨(TopologyByExample.Sheet.pseudocompactSpace_iff (X := X) (P := unitInterval × unitInterval) (b := true)).2, (TopologyByExample.Sheet.pseudocompactSpace_iff (X := X) (P := unitInterval × unitInterval) (b := true)).1, (TopologyByExample.Sheet.ccc_iff (X := X) (P := unitInterval × unitInterval) (b := true)).2, (TopologyByExample.Sheet.ccc_iff (X := X) (P := unitInterval × unitInterval) (b := true)).1, TopologyByExample.Sheet.not_extremallyDisconnected_square (X := X) (b := true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered square sheet](../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ is, and it satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does. It is not [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

By the facts in the [description of the space](../operators/layered-square-sheet.md), $\Sigma_Q^{\ast}(X)$ and $X\times Q$ have the same continuous real functions. So one is pseudocompact if and only if the other is. Since $Q$ is compact, [the product is pseudocompact if $X$ is](product-pseudocompact-compact-factor.md), and [$X$ is pseudocompact if the product is](product-pseudocompact-first-factor.md).

Let $\mathcal W$ be a family of disjoint nonempty open subsets of $\Sigma_Q^{\ast}(X)$. Each $W\in\mathcal W$ contains a set $U_W\setminus E_W$ with $U_W$ open and nonempty in the product and $E_W\in\mathcal J$. The sets $U_W$ are disjoint, because a nonempty intersection $U_W\cap U_{W'}$ is not contained in $E_W\cup E_{W'}$. So $\mathcal W$ is countable if $X\times Q$ satisfies the countable chain condition. The converse is clear, since $\Sigma_Q^{\ast}(X)$ has the finer topology. As $Q$ is separable, [the product satisfies the countable chain condition if $X$ does](product-countable-chain-condition-separable.md), and [$X$ satisfies it if the product does](product-countable-chain-condition-first-factor.md).

Let $V=[0,\tfrac12)\times[0,1]$. The closure of $X\times V$ in the product is $X\times\overline V$ with $\overline V=[0,\tfrac12]\times[0,1]$. By the third fact it is also the closure in $\Sigma_Q^{\ast}(X)$, and its interior in $\Sigma_Q^{\ast}(X)$ is its interior in the product. Since $\overline V$ is not open, the closure of the open set $X\times V$ is not open in $\Sigma_Q^{\ast}(X)$. $\blacksquare$
