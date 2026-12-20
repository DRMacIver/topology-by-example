---
name: A Bernstein graph over the countable ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OrdinalBernsteinGraph.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OrdinalBernsteinGraph.nontrivial}
lean:
  type: TopologyByExample.OrdinalBernsteinGraph.Space
  module: TopologyByExample.Spaces.OrdinalBernsteinGraph
forms:
  subject: the Bernstein graph over the countable ordinals
---
## Definition

Let $\omega_1$ be the [first uncountable ordinal](../omega-one/index.md)
with its order topology. In $\mathbb R\times\omega_1$ choose one point
$(r,\alpha)$ for every pair $(K,\alpha)$ of an uncountable closed
set $K\subseteq\mathbb R$ and an ordinal $\alpha<\omega_1$. Require
$r\in K$ and use each real coordinate at most once. Give the set $X$
of chosen points the subspace topology. Write $r(x)$ and $a(x)$ for
the real and ordinal coordinates of $x$.

There are $\mathfrak c$ pairs. The closed sets are determined by
the basic open intervals in their complements, and the closed unit
intervals $[t,t+1]$ already give $\mathfrak c$ uncountable closed
sets. Also $\aleph_1\le\mathfrak c$. Each uncountable closed set
has cardinality $\mathfrak c$ by the perfect set theorem, so one
may well order the pairs in order type the initial ordinal of
$\mathfrak c$ and choose a fresh real at each stage.

## Description

The graph has [countable extent](countable-extent.md) but is
[not Lindelöf](lindelof.md), so it
[is not a D-space](../../theorems/countable-extent-van-douwen-d-space-implies-lindelof.md).
It is [completely regular](completely-regular.md),
[submetrizable](submetrizable.md) and of
[cardinality $\mathfrak c$](cardinality-c.md), hence of
[cardinality at most $2^{\mathfrak c}$](../../theorems/cardinality-c-implies-cardinality-at-most-2-to-c.md).
Thus it is [hereditarily realcompact](../../theorems/submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-hereditarily-realcompact.md).
