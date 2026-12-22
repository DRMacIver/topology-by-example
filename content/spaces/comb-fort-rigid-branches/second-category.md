---
value: false
status: lean
lean: TopologyByExample.CombFortRigid.isMeagre
lean_proof: "fun h ↦ h TopologyByExample.CombFortRigid.isMeagre"
---
For each $y \in H$, the set $F_y = \{p\} \cup (X_1 \times \{y\})$ is closed in $X$ and has empty interior because $H$ has no isolated points and every neighbourhood of $p$ contains full branches. Since $H$ is countable and $X = \bigcup_{y \in H} F_y$, $X$ is meagre in itself. $\blacksquare$
