---
value: true
status: lean
lean: TopologyByExample.FuzzySlalom.locallyArcConnected
lean_proof: "@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ TopologyByExample.FuzzySlalom.locallyArcConnected inferInstance"
---
Every basic open neighbourhood of a point in $[0, 1]^{(\mathbb{N} \times \mathbb{N}) \sqcup \kappa}$
contains an open coordinate box $B = \{y : \forall p \in F,\, a_p < y(p) < b_p\}$. Whenever
$u, v \in B$, every point $w$ with $\min(u, v) \le w \le \max(u, v)$ coordinatewise also lies in
$B$. Hence $\min(u, v)$ and the injective slide arcs from $\min(u, v)$ to $u$ and $v$ remain inside
$B \cap X$, so $B \cap X$ is an arc-connected open neighbourhood. $\blacksquare$
