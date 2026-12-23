---
name: Countably compact space with two open layers of ultrafilters
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeLayers.UltrafilterSpace"
  module: TopologyByExample.Spaces.ThreeLayerExamples
forms:
  subject: the countably compact space with two open layers of ultrafilters
---
## Definition

Let $\beta\mathbb N$ be the [space of ultrafilters on $\mathbb N$](../stone-cech-naturals/index.md), and let $D$ be its set of principal ultrafilters. There are [disjoint countably compact sets $T,S\subseteq\beta\mathbb N$](results/layers.md) with at most $\mathfrak c$ points such that $D\subseteq T$ and $T\cap\overline S\ne\varnothing$. Fix two sets with these properties. The space is the [space with three layers](../../glossary/three-layers.md) $\Lambda_{\beta\mathbb N}(S;T,T)$. So it consists of two open copies of $T$ and a closed copy of $S$. A neighbourhood of a point in the copy of $S$ contains points of both copies of $T$.

## Description

The space is [countably compact](countably-compact.md) and [separable](separable.md), and it has [no nontrivial convergent sequences](sequentially-discrete.md). It has [cardinality $\mathfrak c$](cardinality-c.md).

The space is [totally disconnected](totally-disconnected.md) and [semiregular](semiregular.md), but it is [not Urysohn](urysohn.md): the two copies of a point in $T\cap\overline S$ do not have disjoint closed neighbourhoods.
