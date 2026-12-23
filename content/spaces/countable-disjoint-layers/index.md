---
name: Countable space with two disjoint open layers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeLayers.CountableSpace false"
  module: TopologyByExample.Spaces.ThreeLayerExamples
forms:
  subject: the countable space with two disjoint open layers
---
## Definition

Let $Y$ be the [Arens–Fort space](../arens-fort-space/index.md), and let $p$ be its only point that is not isolated. Let $Y_0=Y\setminus\{p\}$, and let $z=(p,p,p)$. Consider the following subsets of $Y^3$.
$$L=Y_0\times\{p\}\times\{p\},\qquad A=(Y_0\times Y_0\times\{p\})\cup\{z\},\qquad B=Y_0\times\{p\}\times Y_0.$$

The space is the [space with three layers](../../glossary/three-layers.md) $\Lambda_{Y^3}(L;A,B)$. So it is countable, its upper layers are the copies of $A$ and $B$, and its lower layer is the copy of $L$.

## Description

The space is [totally separated](totally-separated.md) and [semiregular](semiregular.md), but it is [not regular](regular.md): the point of the first upper layer over $z$ has no closed neighbourhood in this layer. The space is [countable](countable.md) and [scattered](scattered.md), and it has [no nontrivial convergent sequences](sequentially-discrete.md).
