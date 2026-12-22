---
name: 'Metric fan with a Sierpiński vertex'
aliases: []
construction: base
lean:
  type: "TopologyByExample.FanSierpinskiVertex"
  module: TopologyByExample.Spaces.SierpinskiLimits
forms:
  subject: 'the metric fan with a Sierpiński vertex'
---
## Definition

Let $v$ be the vertex of the [metric fan](../metric-fan/index.md) $F$. The space is $F \cup \{q\}$, where $q$ is a new point. A set $U$ is open if $U \cap F$ is open in $F$, and $q \in U$ whenever $v \in U$.

Equivalently, the space is the subspace $(F \times \{0\}) \cup \{(v, 1)\}$ of the product of $F$ with the [Sierpiński space](../sierpinski-space/index.md) $\{0, 1\}$, whose open point is $1$. Here $q$ is $(v, 1)$ and every other
point $x$ is $(x, 0)$. The sets $U \times \{0, 1\}$ and $U \times \{1\}$ with $U$ open in $F$ form a base of the product. The first meets the subspace in $U$, together with $q$ if $v \in U$. The second meets it in $\{q\}$ or in the empty set. These traces
form a base of the topology above.

## Description

The space is [second countable](second-countable.md) and [not T₁](t1.md), and $v$ is [the only point that is not isolated](almost-discrete.md). The point $v$ has no compact neighbourhood, so the space is [not weakly locally compact](weakly-locally-compact.md).
