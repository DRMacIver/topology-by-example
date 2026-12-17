---
value: true
status: lean
lean: TopologyByExample.FuzzyTower.locallyArcConnected
lean_proof: "@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ TopologyByExample.FuzzyTower.locallyArcConnected inferInstance"
---
Every basic open neighbourhood of a point in $[0, 1]^{\mathbb{N} \sqcup \omega_1}$ contains an
open coordinate box $B = \{y : \forall p \in F,\, a_p < y(p) < b_p\}$. Whenever $u, v \in B$,
every point $w$ satisfying $\min(u, v) \le w \le \max(u, v)$ coordinatewise also lies in $B$. In
particular, both $\max(u, v)$ and the injective slide arcs from $u$ and $v$ to $\max(u, v)$ remain
inside $B \cap X$, so $B \cap X$ is an arc-connected open neighbourhood. $\blacksquare$
