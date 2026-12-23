---
name: Countable space with two open layers with a common point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeLayers.CountableSpace true"
  module: TopologyByExample.Spaces.ThreeLayerExamples
forms:
  subject: the countable space with two open layers with a common point
---
## Definition

Let $Y$ be the [Arens–Fort space](../arens-fort-space/index.md), and let $p$ be its only point that is not isolated. Let $Y_0=Y\setminus\{p\}$, and let $z=(p,p,p)$. Consider the following subsets of $Y^3$.
$$L=Y_0\times\{p\}\times\{p\},\qquad A=(Y_0\times Y_0\times\{p\})\cup\{z\},\qquad B=Y_0\times\{p\}\times Y_0.$$

The space is the [space with three layers](../../glossary/three-layers.md) $\Lambda_{Y^3}(L;A,B\cup\{z\})$. So it is countable, its upper layers are the copies of $A$ and $B\cup\{z\}$, and its lower layer is the copy of $L$. There are two points over $z$, one in each upper layer.

## Description

The space is [totally disconnected](totally-disconnected.md) and [semiregular](semiregular.md), but it is [not Urysohn](urysohn.md): the two points over $z$ do not have disjoint closed neighbourhoods. The space is [countable](countable.md) and [scattered](scattered.md), and it has [no nontrivial convergent sequences](sequentially-discrete.md).
