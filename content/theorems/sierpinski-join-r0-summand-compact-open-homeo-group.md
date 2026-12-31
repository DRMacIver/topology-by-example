---
name: Compact-open topological homeomorphism group of a Sierpiński join with an R₀ summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.r0
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_of_r0_left
lean_proof: "⟨fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_of_r0_left, fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), and the compact-open topology turns $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into [topological groups](../properties/compact-open-homeo-group.md), then the same holds for $\operatorname{Homeo}(X \triangleleft Y)$.

## Proof

Because one summand is $R_0$, restriction gives a bijection $\operatorname{Homeo}(X \triangleleft Y) \simeq \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. Every compact subset of $X \triangleleft Y$ either avoids $X$ (in which case it is a compact subset of $Y$) or maps into a target open set containing all of $Y$, so the bijection is a homeomorphism for the compact-open topologies, and the product of two topological groups is a topological group. $\blacksquare$
