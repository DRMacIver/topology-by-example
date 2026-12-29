---
name: Baire space with isolated points over pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BairePairTips.Space Unit
  module: TopologyByExample.Spaces.BairePairTips
forms:
  subject: Baire space with isolated points over pairs
---
## Definition

In [Baire space](../baire-space/index.md) $P=\mathbb N^{\mathbb N}$,
let $o$ be the zero sequence and fix a sequence $(d_n)_{n\in\mathbb N}$
with dense range. Adjoin a distinct point $p_n$ for each $n$. To each
open $V\subseteq P$ associate
$$
L(V)=V\cup\{p_n:o\in V\text{ or }d_n\in V\}.
$$
Take the sets $L(V)$ and the singletons $\{p_n\}$ as a base.
Thus $p_n$ belongs to every neighbourhood of both $o$ and $d_n$.

These sets cover the space. At a point of $P$ in $L(V)\cap L(W)$
the set $L(V\cap W)$ refines the intersection. At an added point
its singleton suffices. The traces of the basic sets on $P$ give
its original topology, and $P$ is closed since its complement is
a union of open singletons.

## Description

The added points are [dense and isolated](dense-isolated-points.md).
Every neighbourhood of $o$ contains them all, so $o$ belongs to the
closure of every nonempty open set. This gives
[superconnectedness](superconnected.md).

The space is [$T_{1/2}$](t-half.md), [second countable](second-countable.md)
and [metacompact](metacompact.md), yet
[fails local σ-compactness](sigma-compact.md).
One can also [double each original point](../baire-pair-tips-doubled/index.md).
