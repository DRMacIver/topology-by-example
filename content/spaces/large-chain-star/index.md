---
name: Star of chains over a large ordinal
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalChainStar TopologyByExample.OrdinalChainStar.Large
  module: TopologyByExample.Spaces.OrdinalChainStar
forms:
  subject: the star of chains over a large ordinal
---
## Definition

Let $\lambda$ be the least ordinal of cardinality greater than $2^{\mathfrak c}$. Take a copy of the well-ordered set $[0,\alpha]$ for each [ordinal](../../glossary/ordinal-and-cofinality.md) $\alpha<\lambda$, and write $(\alpha,\beta)$ for the point $\beta$ of the copy belonging to $\alpha$. The points of the space are these pairs, with $\beta\le\alpha<\lambda$, and one further point $r$, the *apex*. Let $(\alpha,\beta)\le(\alpha,\gamma)$ when $\beta\le\gamma$, and let $(\alpha,0)\le r$ for every $\alpha$; no other two distinct points are comparable. The open sets are the [upper sets](../../glossary/specialisation-preorder.md) of this partial order, that is, the sets which contain $y$ whenever they contain some $x\le y$.

Thus the least neighbourhood of $(\alpha,0)$ is $U_\alpha=\{r\}\cup\{(\alpha,\beta):\beta\le\alpha\}$, and the least neighbourhood of $(\alpha,\beta)$ with $\beta>0$ is $\{(\alpha,\gamma):\beta\le\gamma\le\alpha\}$. The point $r$ is isolated.

## Description

The space is [contractible](contractible.md) and [rigid](rigid.md): the well-ordered copies have pairwise different lengths, so no homeomorphism can interchange them. Each copy with more than one point ends in an isolated point, and the space is not [weakly Lindelöf](weakly-lindelof.md). It has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and [no dense set of cardinality at most $\mathfrak c$](density-at-most-c.md).
