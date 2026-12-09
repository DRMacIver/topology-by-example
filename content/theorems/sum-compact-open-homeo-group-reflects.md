---
name: Disjoint sum reflects having a compact-open topological homeomorphism group
kind: transfer
operator: sum
clauses:
- - ~result.compact-open-homeo-group
  - arg1.compact-open-homeo-group
- - ~result.compact-open-homeo-group
  - arg2.compact-open-homeo-group
status: lean
lean: TopologyByExample.sum_compactOpenHomeoGroup_reflects_left
lean_proof: ⟨fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_left
  (X := X) (Y := Y)), fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_right
  (X := X) (Y := Y))⟩
---
## Statement

If a disjoint sum $X \sqcup Y$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then both $X$ and $Y$ do.

## Proof

The map sending $f \in \operatorname{Homeo}(X)$ to $f \sqcup \operatorname{id}_Y \in \operatorname{Homeo}(X \sqcup Y)$ is a group homomorphism and a topological embedding for the compact-open topologies: every subbasic set $M(K, U)$ in $\operatorname{Homeo}(X)$ is the preimage of $M(\operatorname{inl}(K), \operatorname{inl}(U))$, while preimages of subbasic sets in $\operatorname{Homeo}(X \sqcup Y)$ restrict to $M(\operatorname{inl}^{-1}(K), \operatorname{inl}^{-1}(U))$ (or $\emptyset$). Hence continuity of composition and inversion on $\operatorname{Homeo}(X \sqcup Y)$ passes to $\operatorname{Homeo}(X)$, and symmetrically to $\operatorname{Homeo}(Y)$. $\blacksquare$
