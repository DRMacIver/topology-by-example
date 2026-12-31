---
name: A Sierpiński join reflects having a compact-open topological homeomorphism group
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.compact-open-homeo-group
  - arg1.compact-open-homeo-group
- - ~result.compact-open-homeo-group
  - arg2.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_reflects
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_compactOpenHomeoGroup_reflects (X := X) (Y := Y)).2)⟩"
---
## Statement

If the compact-open topology turns $\operatorname{Homeo}(X \triangleleft Y)$ into a [topological group](../properties/compact-open-homeo-group.md), then the same holds for $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$.

## Proof

Extending autohomeomorphisms of $X$ or $Y$ by the identity on the other summand gives topological group embeddings of $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into $\operatorname{Homeo}(X \triangleleft Y)$ for the compact-open topologies: subbasic open sets $M(K, U)$ in $\operatorname{Homeo}(X)$ pull back from $M(K, U \cup Y)$ in $\operatorname{Homeo}(X \triangleleft Y)$, and subbasic open sets $M(K, U)$ in $\operatorname{Homeo}(Y)$ pull back from $M(K, U)$ in $\operatorname{Homeo}(X \triangleleft Y)$. $\blacksquare$
