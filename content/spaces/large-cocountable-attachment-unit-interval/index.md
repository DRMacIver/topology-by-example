---
name: Unit interval with a large cocountable attachment
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableAttachment.Large
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the unit interval with a large cocountable attachment
---
## Definition

Let $D = \mathcal{P}(\mathcal{P}(\mathbb{R}))$, a set of cardinality $2^{2^{\mathfrak c}}$. The underlying set is the disjoint union $X = [0,1] \sqcup D$. A set $U \subseteq X$ is open when $U \cap [0,1]$ is open in the unit interval and, if $U$ is nonempty, $D \setminus U$ is countable.

## Description

The unit interval is a closed subspace, and every nonempty open set contains all but countably many of the added points. So the space is [hyperconnected](hyperconnected.md), while its square is a [KC space](kc-square.md) and it is [hereditarily Lindelöf](hereditarily-lindelof.md). It has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md), is [not totally path-disconnected](totally-path-disconnected.md) and is [not homogeneous](homogeneous.md).
