---
name: Pseudocompactness and the countable chain condition in layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~arg1.pseudocompact, result.pseudocompact]
  - [~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~result.extremally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.pseudocompactSpace_iff
lean_proof: "⟨(TopologyByExample.Sheet.pseudocompactSpace_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.pseudocompactSpace_iff (X := X) (P := ℕ → Bool) (b := true)).1, (TopologyByExample.Sheet.ccc_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.ccc_iff (X := X) (P := ℕ → Bool) (b := true)).1, TopologyByExample.Sheet.not_extremallyDisconnected_cantor (X := X) (b := true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered Cantor sheet](../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ is, and it satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does. It is not [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

By the facts in the [description of the space](../operators/layered-cantor-sheet.md), $\Sigma_C^{\ast}(X)$ and $X\times C$ have the same continuous real functions. So one is pseudocompact if and only if the other is. Since $C$ is compact, [the product is pseudocompact if $X$ is](product-pseudocompact-compact-factor.md), and [$X$ is pseudocompact if the product is](product-pseudocompact-first-factor.md).

Let $\mathcal W$ be a family of disjoint nonempty open subsets of $\Sigma_C^{\ast}(X)$. Each $W\in\mathcal W$ contains a set $U_W\setminus E_W$ with $U_W$ open and nonempty in the product and $E_W\in\mathcal J$. The sets $U_W$ are disjoint, because a nonempty intersection $U_W\cap U_{W'}$ is not contained in $E_W\cup E_{W'}$. So $\mathcal W$ is countable if $X\times C$ satisfies the countable chain condition. The converse is clear, since $\Sigma_C^{\ast}(X)$ has the finer topology. As $C$ is separable, [the product satisfies the countable chain condition if $X$ does](product-countable-chain-condition-separable.md), and [$X$ satisfies it if the product does](product-countable-chain-condition-first-factor.md).

Let $V$ be the set of all sequences in $C$ whose first term equal to $1$ exists and has an even index. The set $V$ is open. The zero sequence is in its closure, but every neighbourhood of it contains sequences whose first term equal to $1$ has an odd index, and these are not in $\overline V$. The closure of $X\times V$ in the product is $X\times\overline V$. By the third fact it is also the closure in $\Sigma_C^{\ast}(X)$, and its interior in $\Sigma_C^{\ast}(X)$ is its interior in the product. Since $\overline V$ is not open, the closure of the open set $X\times V$ is not open in $\Sigma_C^{\ast}(X)$. $\blacksquare$
