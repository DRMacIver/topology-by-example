---
name: Cofinite ordinal columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteOrdinalColumns.Space
  module: TopologyByExample.Spaces.CofiniteOrdinalColumns
forms:
  subject: the space of cofinite ordinal columns
---
## Definition

Let $\Omega=\omega_1$ be the [first uncountable ordinal](../omega-one/index.md).
For each $n\in\mathbb N$ put
$$
C_n=\{n\}\times\{0,\ldots,n\}\times[0,\Omega).
$$
Within the column $C_n$, order the points by the lexicographic order
of their ranks $(k,\alpha)$, with $k$ compared first.
On $X=\bigcup_{n\in\mathbb N}C_n$ take as open sets the empty set
and the sets that contain all but finitely many whole columns and
cut each remaining column in an initial segment, possibly empty.

## Description

Each discrete subspace is [finite](no-infinite-discrete-subspace.md).
The space is [sequentially compact](sequentially-compact.md) and
[first countable](first-countable.md), yet no point has a
[Lindelöf neighbourhood](locally-lindelof.md).
The different order types of the columns make the space [rigid](rigid.md).
