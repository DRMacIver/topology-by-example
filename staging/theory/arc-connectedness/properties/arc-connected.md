---
name: Arc connected
aliases: []
role: secondary
cross_ids:
  steen-seebach: arc-connected
  pi-base: P000038
lean: TopologyByExample.ArcConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.arcConnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 29"}
forms:
  adjective: arc connected
  predicate: is arc connected
  negation: is not arc connected
  plural: are arc connected
  plural_negation: are not arc connected
---
## Definition

A space $X$ is **arc connected** if for any distinct points $x,y \in X$ there is an injective continuous map $\gamma : [0,1] \to X$ with $\gamma(0)=x$ and $\gamma(1)=y$. In particular the empty space and every singleton space are arc connected.
