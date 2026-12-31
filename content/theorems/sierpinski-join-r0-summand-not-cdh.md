---
name: A Sierpiński join of nonempty spaces with an R₀ summand and separable lower summand is not countable dense homogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.r0
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
- - ~arg2.r0
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_cdh_of_r0_left
lean_proof: "⟨fun hr hs h ↦ by let _ := hr; let _ := hs; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_cdh_of_r0_left h, fun hr hs h ↦ by let _ := hr; let _ := hs; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_cdh_of_r0_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty, $Y$ is [separable](../properties/separable.md), and at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), then $X \triangleleft Y$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D$ be a countable dense subset of $Y$, and pick $x \in X$. Then both $D$ and $D \cup \{x\}$ are countable dense subsets of $X \triangleleft Y$, yet [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), because one of them is $R_0$, and therefore none can map $D$ onto $D \cup \{x\}$. $\blacksquare$
