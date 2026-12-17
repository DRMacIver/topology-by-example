---
name: Group of integer vectors with real weights
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WeightedIntegerGroup.Space
  module: TopologyByExample.Spaces.QuasicomponentPairs
forms:
  subject: the group of integer vectors with real weights
---
## Definition

Put $I=\mathbb R\times\mathbb R$. Let $G$ consist of pairs $(n,f)$
where $n\in\mathbb Z$ and $f:I\to\mathbb Z$ has finite support.
Define the height by
$$
h(n,f)=n+\sum_{(a,i)\in I} a f(a,i).
$$
Give $G$ the subspace topology under the injection
$$
(n,f)\longmapsto (h(n,f),f)\in\mathbb R\times\mathbb Z^I,
$$
with the usual topology on $\mathbb R$ and the product of discrete
topologies on $\mathbb Z^I$. A basic neighbourhood constrains the
height to an open interval and fixes the coefficients on a finite
set of indices.

## Description

This [topological group](admits-topological-group-structure.md) is
[totally disconnected](totally-disconnected.md), yet
[all the points $(n,0)$ lie in a single quasicomponent](results/integers.md).
In particular it has [a disconnected quasicomponent](connected-quasicomponents.md).
