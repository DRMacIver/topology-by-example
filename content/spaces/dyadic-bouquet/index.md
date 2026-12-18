---
name: Dyadic bouquet
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DyadicBouquet.Space
  module: TopologyByExample.Spaces.DyadicBouquet
forms:
  subject: the dyadic bouquet
---
## Definition

Let $D$ be the [dyadic tree with a free ultrafilter](../dyadic-ultrafilter/index.md),
with tip $p$. Fix a proper regular open neighbourhood $B$ of $p$.
Such a neighbourhood exists by
[semiregularity](../../families/dyadic-trees/values/semiregular.md)
and the [closedness of singletons](../../families/dyadic-trees/values/t1.md).

Take copies $D_i$ of $D$ indexed by $i\in\mathbb N$, identifying their
tips to a single point, again called $p$. Write $B_i$ for the copy of
$B$ in $D_i$. A set $U$ is open if each trace $U\cap D_i$ is open in
$D_i$ and, whenever $p\in U$, we have $B_i\subseteq U$ for all but
finitely many $i$. These conditions are preserved by arbitrary unions
and finite intersections. Each copy has its original topology, since
an open set in it containing $p$ extends by taking the whole of every
other copy, and an open set missing $p$ is already open in the bouquet.

## Description

The common tip is a [dispersion point](has-dispersion-point.md).
The sets $B_i$ allow [regular open neighbourhoods](semiregular.md)
there, but their boundaries obstruct
[countable paracompactness](countably-paracompact.md).
