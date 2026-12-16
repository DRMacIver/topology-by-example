---
name: Theta graph
aliases: ['$\theta$-graph']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThetaGraph
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the theta graph
---
## Definition

The **theta graph** is the quotient of three disjoint copies of $[0,1]$ obtained
by identifying all three left endpoints to one vertex and all three right
endpoints to a second vertex.

## Description

Collapsing one of the three edges gives the [figure-eight](../figure-eight/index.md)
up to homotopy. Both graphs have [nonabelian fundamental group](abelian-fundamental-group.md).
Every homeomorphism of the figure-eight
[fixes its branch point](../figure-eight/homeomorphism-fixed-point-property.md). On the theta
graph one can exchange the vertices and cycle the edges, giving a
[homeomorphism without a fixed point](homeomorphism-fixed-point-property.md).
