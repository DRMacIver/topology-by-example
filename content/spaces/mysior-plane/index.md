---
name: Mysior plane
aliases: []
cross_ids:
  pi-base: S000215
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MysiorPlane
  module: TopologyByExample.Spaces.MysiorPlane
forms:
  subject: the Mysior plane
---
## Definition

The **Mysior plane** has underlying set $\mathbb{R}^2$. Every point off the horizontal axis is isolated. A neighbourhood base at $(x,0)$ consists of the sets
$$
U_\varepsilon(x)=\{(x,y):|y|<\varepsilon\}
\cup\{(x+1+y,y):0<y<\varepsilon\}
\cup\{(x+\sqrt2+y,-y):0<y<\varepsilon\},
\qquad \varepsilon>0.
$$
Equivalently, one can restrict $\varepsilon$ to $1/n$ for positive integers $n$.

## Description

The space is [first countable](first-countable.md), [T₁](t1.md), [zero-dimensional](zero-dimensional.md) and [scattered](scattered.md). The horizontal axis has nonisolated points, so the space is [not discrete](discrete.md). The isolated points on the line $y=1$ give an uncountable disjoint family of open singletons, so the [countable chain condition fails](countable-chain-condition.md).
