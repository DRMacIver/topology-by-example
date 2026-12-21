---
name: Ordinal layers over $\beta\mathbb N$ under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalLayerChain.Space
  module: TopologyByExample.Spaces.UpperChain.OrdinalLayers
forms:
  subject: the ordinal layers under a Scott chain
---
## Definition

Start with the [extension of $\beta\mathbb N$ by ordinal intervals](../ordinal-layers/index.md).
Keep every original point. At depth zero keep exactly the intervals for
open neighbourhood families $N_y$. At depth $d+1$ keep the intervals
for all labels occurring at depth $d$ in the retained intervals. Keep
every copy of each selected interval. Let $K$ be this subspace.

The subspace $K$ is open. It contains all the root sequences, and its
trace on any interval is empty or the whole interval. Under a map in
the third [openness condition](../ordinal-layers/index.md), the inverse
image of $K$ is empty, the whole interval or the interval minus its
last point. Indeed, retaining the parent retains its entire child
interval. The finite intersection condition holds since $K$ contains
all original points.

Let $T$ be a disjoint copy of the [Scott chain](../nat-top-scott/index.md)
on $\mathbb N\cup\{\top\}$. Write
$R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$.

Take as open sets of $X=K\cup T$ the empty set, the rays $R_n$, and all
sets $V\cup T$ with $V$ open in $K$. These form a topology since every
ray is contained in every set of the last kind. The two subspaces have
their original topologies, with $K$ closed and $T$ open.

## Description

The rays form a [countable $\pi$-base](countable-pi-weight.md) and
show that $X$ has no [isolated points](has-isolated-point.md). The resulting
space has [cardinality at most $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md), is
[compactly generated](k2-space.md), [pseudoradial](pseudoradial.md)
and [countable-dimensional](countable-dimensional.md), and still
[contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
