---
name: Pseudocompactness and the countable chain condition in layered blade fans
kind: transfer
operator: layered-blade-fan
clauses:
  - [~arg1.pseudocompact, result.pseudocompact]
  - [~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.pseudocompactSpace_iff
lean_proof: "⟨(TopologyByExample.BladeFan.pseudocompactSpace_iff (X := X) (k := some true)).2, (TopologyByExample.BladeFan.pseudocompactSpace_iff (X := X) (k := some true)).1, (TopologyByExample.BladeFan.ccc_iff (X := X) (k := some true)).2, (TopologyByExample.BladeFan.ccc_iff (X := X) (k := some true)).1⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ is, and it satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

By the facts in the [description of the fan](../operators/layered-blade-fan.md), $\Phi_{1}^{\ast}(X)$ has the same continuous real functions as $K$. So it is pseudocompact if and only if $K$ is, and [$K$ is pseudocompact if and only if $X\times C$ is](uniform-cone-pseudocompact.md). Since $C$ is compact, [$X\times C$ is pseudocompact if $X$ is](product-pseudocompact-compact-factor.md), and [$X$ is pseudocompact if $X\times C$ is](product-pseudocompact-first-factor.md).

Let $\mathcal W$ be a family of disjoint nonempty open subsets of $\Phi_{1}^{\ast}(X)$. Each $W\in\mathcal W$ contains a set $U_W\setminus E_W$ with $U_W$ open and nonempty in $K$ and $E_W\in\mathcal J$. The sets $U_W$ are disjoint, because a nonempty intersection $U_W\cap U_{W'}$ is not contained in $E_W\cup E_{W'}$. So $\Phi_{1}^{\ast}(X)$ satisfies the countable chain condition if $K$ does, and the converse is clear, since $\Phi_{1}^{\ast}(X)$ has the finer topology. Moreover, [$K$ satisfies it if and only if $X\times C$ does](uniform-cone-countable-chain-condition.md). As $C$ is separable, [$X\times C$ satisfies it if $X$ does](product-countable-chain-condition-separable.md), and [$X$ satisfies it if $X\times C$ does](product-countable-chain-condition-first-factor.md). $\blacksquare$
