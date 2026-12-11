---
name: A countable point stabiliser forces countability in a separable countable dense homogeneous space
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, countable]
status: lean
lean: TopologyByExample.HomeoGroups.countable_of_countable_stabilizer
---
## Statement

Let $X$ be a [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space. If for some $x \in X$ only countably many homeomorphisms of $X$ fix $x$, then $X$ is [countable](../properties/countable.md).

## Proof

Fix a countable dense subset $D$ of $X$. For each $d \in D$ there are at most countably many homeomorphisms taking $x$ to $d$. Indeed, if $g$ is one such map, every other is $g \circ k$ for some $k$ fixing $x$.

For each $y \in X$ there is a homeomorphism $h$ carrying $D \cup \{x,y\}$ onto $D$. Thus $y \in h^{-1}(D)$ and $h(x) \in D$. Only countably many $h$ are possible, so these countable inverse images cover $X$. $\blacksquare$
