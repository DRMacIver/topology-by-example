---
name: A Sierpiński join with an R₀ summand has a compact-open topological homeomorphism group when both summands do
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

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves both summands](../operators/sierpinski-join.md), and restriction is a group isomorphism $\operatorname{Homeo}(X \triangleleft Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. We show that it is a homeomorphism for the compact-open topologies. Write $S(K, W)$ for the set of autohomeomorphisms $h$ with $h(K) \subseteq W$, where $K$ is compact and $W$ is open; these sets form a subbase.

*Restriction is continuous.* If $K \subseteq X$ is compact and $U \subseteq X$ is open, then $h|_X \in S(K, U)$ exactly when $h \in S(K, U \cup Y)$. If $K \subseteq Y$ is compact and $V \subseteq Y$ is open, then $h|_Y \in S(K, V)$ exactly when $h \in S(K, V)$.

*Its inverse is continuous.* Let $K \subseteq X \triangleleft Y$ be compact and $W \subseteq X \triangleleft Y$ open. If $K \subseteq Y$, then $h \in S(K, W)$ exactly when $h|_Y \in S(K, W \cap Y)$. If $K$ meets $X$, then $S(K, W)$ is empty unless $W$ meets $X$, and then $Y \subseteq W$, so $h \in S(K, W)$ exactly when $h|_X \in S(K \cap X, W \cap X)$; here $K \cap X$ is closed in $K$ and hence compact.

A product of two topological groups is a topological group, so $\operatorname{Homeo}(X \triangleleft Y)$ is one. $\blacksquare$
