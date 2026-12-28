---
name: Cantor levels with the column refinement at the limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ColumnLimit.Space
  module: TopologyByExample.Spaces.ColumnLimit
forms:
  subject: the Cantor levels with the column refinement at the limit
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the [Cantor set](../cantor-set/index.md).
Choose a countable dense set $P\subseteq C$. Let $\mathbb N^*$ be the
[one-point compactification](../../operators/one-point-compactification.md)
of the discrete natural numbers, with limit point $\infty$.

On $X=C\times\mathbb N^*$ call a set $W$ open if both of the following
conditions hold.

* Its trace on the limit level $C\times\{\infty\}$ is open in the
  [column refinement of the Cantor set](../cantor-column-refinement/index.md).
* For each $x\in W$ there are a product open neighbourhood $U$ of $x$
  and a countable set $E\subseteq C\setminus P$ such that
  $$
  U\cap\big((C\setminus E)\times\mathbb N\big)\subseteq W.
  $$

The conditions pass to unions, and for the intersection of two open
sets one can intersect the product neighbourhoods and take the union
of the two exceptional sets.

## Description

The marked points $P\times\mathbb N$ give a countable dense set
witnessing [countable pracompactness](countably-pracompact.md).
The space is [submetrizable](submetrizable.md) and therefore has a
[regular $G_\delta$-diagonal](../../theorems/submetrizable-implies-regular-gdelta-diagonal.md).
Allowing countable exceptions rules out
[countable $\pi$-character](countable-pi-character.md).
The [closed limit level](results/limit.md) obstructs
[countable tightness](countable-tightness.md) and
[countable metacompactness](countably-metacompact.md), and forces
[weight greater than the continuum](weight-at-most-c.md).
