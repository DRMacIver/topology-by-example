---
name: Arens–Fort extension of the oscillating pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OscillatingPairs.Extension.nonempty}
lean:
  type: TopologyByExample.OscillatingPairs.Extension
  module: TopologyByExample.Spaces.OscillatingProfile
forms:
  subject: the Arens–Fort extension of the oscillating pairs
---
## Definition

Let $Y\subseteq Z=\mathbb N^{\omega_1}$ be the
[space of oscillating pairs of rows](../oscillating-pairs/index.md).
Write $A$ for the [Arens–Fort space](../arens-fort-space/index.md)
with distinguished point $p=(0,0)$.

Choose a [dense sequence](results/dense-sequence.md) $(d_k)$ in $Z$.
Use a bijection $\mathbb N^2\to\mathbb N$ to number the columns
$m=\langle k,j\rangle$ of $A$. Put
$$
X=(Y\times\{p\})\ \cup\
\{(d_k,(m,n)):m=\langle k,j\rangle,\ (m,n)\ne p\}
\ \subseteq\ Z\times A
$$
with the subspace topology. Thus every ordinary point of $A$ has a
single point above it. Each term of the dense sequence labels
infinitely many columns.

## Description

The new points form a [countable dense set of isolated
points](results/remainder.md), yet [every compact subspace is
finite](anticompact.md). In particular no sequence of new points
converges to an old point.

The closed copy of $Y$ keeps the [diagonal from being a
$G_\delta$](gdelta-diagonal.md). The extension is still
[hereditarily Lindelöf](hereditarily-lindelof.md), and every
neighbourhood assignment has a [closed discrete
kernel](van-douwen-d-space.md).
