---
name: The half-interval extension of a T₁ space with two points is neither regular nor normal
kind: transfer
operator: half-interval-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.regular]
  - [~arg1.t1, ~result.normal]
status: lean
lean: TopologyByExample.HalfIntervalExtension.not_regular_not_normal
lean_proof: "⟨fun h1 ↦ by let _ := h1; exact TopologyByExample.HalfIntervalExtension.not_regularSpace, fun h1 ↦ by let _ := h1; exact TopologyByExample.HalfIntervalExtension.not_normalSpace⟩"
---
## Statement

If $X$ is a [$T_1$](../properties/t1.md) space with at least two points, its [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is neither [regular](../properties/regular.md) nor [normal](../properties/normal.md).

## Proof

The extension is [$T_1$](half-interval-extension-t1.md). For distinct points $x, y \in X$ the closed sets $\{x\}$ and $\{y\}$ have [no disjoint open neighbourhoods](half-interval-extension-t2.md), since any two open sets containing $x$ and $y$ share an interval $(0, \varepsilon)$. Thus regularity and normality both fail. $\blacksquare$
