---
name: Initial segments on countably many rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.InitialSegmentRows.Space
  module: TopologyByExample.Spaces.InitialSegmentRowsPaths
forms:
  subject: the space of initial segments on countably many rows
---
## Definition

Let $X=\mathbb N\times\mathbb N$ with rows $R_i=\{i\}\times\mathbb N$.
Besides the empty set, the open sets are those $U$ which contain
all but finitely many rows in full and meet each remaining row in an
initial segment $\{(i,j):j<m_i\}$, possibly empty.

## Description

Each row is closed. Its initial segments give an increasing open cover
of the row with no finite subcover. Every nonempty open set contains
a whole row, so the space [fails core-compactness](core-compact.md)
even though its [topology is countable](countably-many-open-sets.md).

Every sequence $x_i\in R_i$ converges to every point of $X$. This gives
both a [dense compact subset](compact-bounded.md) and a diagonal
argument against the [$k$-Menger property](k-menger.md).
