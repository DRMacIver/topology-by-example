---
name: Half-interval extension of a nontrivial T₁ space is neither regular nor normal
kind: transfer
operator: half-interval-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.regular]
  - [~arg1.t1, ~result.normal]
status: lean
lean: TopologyByExample.HalfIntervalExtension.not_regularSpace
lean_proof: "⟨fun h1 ↦ by let _ := h1; exact TopologyByExample.HalfIntervalExtension.not_regularSpace, fun h1 ↦ by let _ := h1; exact TopologyByExample.HalfIntervalExtension.not_normalSpace⟩"
---
## Statement

If $X$ is nontrivial and [$T_1$](../properties/t1.md), then $X \cup (0, 1]$ is neither [regular](../properties/regular.md) nor [normal](../properties/normal.md).

## Proof

Under the hypotheses, $X \cup (0, 1]$ is $T_1$ and not Hausdorff, so distinct points $x, y \in X$ form disjoint closed singletons that cannot be separated by disjoint open sets. Thus regularity and normality both fail. $\blacksquare$
