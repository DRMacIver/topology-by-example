---
name: Basically disconnected
aliases: []
role: secondary
cross_ids:
  pi-base: P000085
lean: TopologyByExample.BasicallyDisconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff
forms:
  adjective: basically disconnected
  predicate: is basically disconnected
  negation: is not basically disconnected
  plural: are basically disconnected
  plural_negation: are not basically disconnected
---
## Definition

A space $X$ is **basically disconnected** if every cozero set has open
closure. A *cozero set* is a set $\{x \in X : f(x) \ne 0\}$ for some
continuous $f : X \to \mathbb{R}$.
