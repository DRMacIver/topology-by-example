---
name: Ordinal pair with a binary tree of endpoints
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalJoin.Tree
  module: TopologyByExample.Spaces.AlphaProductsNoethJoinTree
forms:
  subject: the ordinal pair with a binary tree of endpoints
---
## Definition

Let $O=\Omega\cup\{\infty\}$ be the
[ordinal pair space](../ordinal-pair/index.md) on the countable
ordinals $\Omega$ with an endpoint. Let $Y$ be the
[branch-closed binary tree](../almost-disjoint-noetherian-nat/index.md).

Replace $\infty$ by $Y$ using the
[endpoint extension](../../theorems/ordinal-pair-endpoint-alpha.md).
Explicitly, take $X=\Omega\sqcup Y$ with the final topology for
the inclusion $Y\to X$ and all maps $s_y:O\to X$ fixing $\Omega$
and taking $\infty$ to $y\in Y$.

## Description

This [compact](compact.md), [hyperconnected](hyperconnected.md)
[Baire space](baire.md) has a [countable network](countable-network.md).
It is [compactly generated](k2-space.md) and
[nonsequential](sequential.md). The space of endpoints determines
the separation between [$\alpha_3$](alpha-3.md) and
[$\alpha_2$](alpha-2.md).
