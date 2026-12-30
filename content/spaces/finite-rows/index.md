---
name: Countable rows indexed by the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteRows.Space
  module: TopologyByExample.Spaces.FiniteRows
forms:
  subject: the space of countable rows
---
## Definition

On $X=\mathbb R\times\mathbb N$, call $R_t=\{t\}\times\mathbb N$
the row with label $t$. The open sets are $\varnothing$ and all sets
containing every point of all but finitely many rows. On the remaining
rows they may contain arbitrary subsets.

## Description

The set $K=\mathbb R\times\{0\}$ is a [compact](results/transversal.md)
dense subspace with the cofinite topology. Moving $K$ through the
countably many heights shows [σ-compactness](sigma-compact.md).
There is even a [countable network](countable-network.md), yet one
cannot always thin a k-cover to a [countable k-cover](k-lindelof.md).
The obstruction comes from having uncountably many infinite rows.

The space is [$T_1$](t1.md), [hyperconnected](hyperconnected.md) and
[strongly 2-homogeneous](strongly-2-homogeneous.md). One can join any two
distinct points by an [injective path](injectively-path-connected.md)
but never by an [arc](arc-connected.md). Even more, one can
[contract the space](pointed-contractions.md) to any point while fixing
it throughout. The [strong deformation retracts](results/deformation-retracts.md)
with more than one point are exactly the subsets meeting continuum many rows.
