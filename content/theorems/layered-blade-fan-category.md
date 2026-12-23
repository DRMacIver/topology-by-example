---
name: Layered blade fans are meagre in themselves
kind: transfer
operator: layered-blade-fan
clauses:
  - [~result.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.isMeagre_layered
lean_proof: "fun h ↦ h (TopologyByExample.BladeFan.isMeagre_layered (X := X))"
---
## Statement

The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ over a nonempty space $X$ is not of the [second category](../properties/second-category.md).

## Proof

The union $L_n$ of $\{\infty\}$ and all blades of level less than $n$ is in $\mathcal J$, so it is closed in $\Phi_{1}^{\ast}(X)$. It has empty interior, because no member of $\mathcal J$ contains a nonempty set $U\setminus E$ with $U$ open in $K$ and $E\in\mathcal J$. So $\Phi_{1}^{\ast}(X)$ is the union of the countably many nowhere dense sets $L_n$. $\blacksquare$
