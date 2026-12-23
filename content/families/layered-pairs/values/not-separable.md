---
property: separable
when: [nonseparable]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.separableSpace_base
lean_proof: "fun h ↦ letI := h; h_nonseparable (TopologyByExample.LayeredPairing.separableSpace_base R)"
---
Let $E$ be a countable set of orbits. The union of these orbits is countable, so it is not dense in $X$ and is disjoint from some nonempty open set $U\subseteq X$. By the second property of a layered pairing $U^*$ is not empty. It is open and disjoint from $E$. $\blacksquare$
