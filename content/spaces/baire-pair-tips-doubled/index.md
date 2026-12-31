---
name: Doubled Baire space with isolated points over pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BairePairTips.Space Bool
  module: TopologyByExample.Spaces.BairePairTips
forms:
  subject: doubled Baire space with isolated points over pairs
---
## Definition

Let $P=\mathbb N^{\mathbb N}$ be [Baire space](../baire-space/index.md),
$o$ its zero sequence and $(d_n)_{n\in\mathbb N}$ the same dense sequence
as in the [single copy](../baire-pair-tips/index.md).
Take $P\times\{0,1\}$ and a distinct extra point
$p_n$ for each $n$. For open $V\subseteq P$ put
$$
L(V)=(V\times\{0,1\})\cup\{p_n:o\in V\text{ or }d_n\in V\}.
$$
Use the sets $L(V)$ and the singletons $\{p_n\}$ as a base.
They cover the space. At any $(x,i)$ in $L(V)\cap L(W)$ the set
$L(V\cap W)$ refines the intersection, and each added point has
its singleton as a basic neighbourhood.

This doubles each original point of
[Baire space with isolated points over pairs](../baire-pair-tips/index.md).
Every open set containing $(x,i)$ also contains $(x,1-i)$.
The set $P\times\{0,1\}$ is closed, since all points outside it
are isolated.

## Description

Every nonempty subset has an accumulation point, giving
[limit point compactness](limit-point-compact.md). The space is
[second countable](second-countable.md) and [metacompact](metacompact.md)
but [fails local σ-compactness](sigma-compact.md).
Its [dense isolated points](dense-isolated-points.md) occur in
every neighbourhood of $(o,0)$, giving
[superconnectedness](superconnected.md).
