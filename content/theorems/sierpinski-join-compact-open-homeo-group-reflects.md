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

For a space $Z$, a compact set $K \subseteq Z$ and an open set $W \subseteq Z$, write $S(K, W)$ for the set of $h \in \operatorname{Homeo}(Z)$ with $h(K) \subseteq W$; these sets form a subbase of the compact-open topology. Extending autohomeomorphisms of $X$ or of $Y$ by the identity on the other summand gives injective homomorphisms of $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into $\operatorname{Homeo}(X \triangleleft Y)$. We show that both are topological embeddings.

*Continuity.* Let $K \subseteq X \triangleleft Y$ be compact and $W \subseteq X \triangleleft Y$ open. If $K \subseteq Y$, the extension of $g \in \operatorname{Homeo}(Y)$ lies in $S(K, W)$ exactly when $g \in S(K, W \cap Y)$, and the extensions of the elements of $\operatorname{Homeo}(X)$ lie in $S(K, W)$ either all or not at all. If $K$ meets $X$, then $S(K, W)$ contains no extension unless $W$ meets $X$, and then $Y \subseteq W$. In that case the extension of $f \in \operatorname{Homeo}(X)$ lies in $S(K, W)$ exactly when $f \in S(K \cap X, W \cap X)$, where $K \cap X$ is closed in $K$ and hence compact, and the extensions of the elements of $\operatorname{Homeo}(Y)$ lie in $S(K, W)$ either all or not at all.

*Openness onto the image.* If $K \subseteq X$ is compact and $U \subseteq X$ is open, then $f \in S(K, U)$ exactly when its extension lies in $S(K, U \cup Y)$. If $K \subseteq Y$ is compact and $V \subseteq Y$ is open, then $g \in S(K, V)$ exactly when its extension lies in $S(K, V)$.

So $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ are isomorphic, as groups with a topology, to subgroups of $\operatorname{Homeo}(X \triangleleft Y)$, and a subgroup of a topological group is a topological group. $\blacksquare$
