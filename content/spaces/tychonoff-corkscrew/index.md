---
name: Tychonoff corkscrew
aliases: [Tychonoff's corkscrew]
cross_ids:
  steen-seebach: [90]
  pi-base: S000088
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TychonoffCorkscrew.Space
  module: TopologyByExample.Spaces.TychonoffCorkscrew
forms:
  subject: the Tychonoff corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 90, pp. 109–111'}
  - {source: pi-base, locator: S000088}
---
## Definition

Let $P$ be the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md),
with top edge $H=[0,\omega_1)\times\{\omega\}$ and right edge
$K=\{\omega_1\}\times\mathbb N$. Take copies $P_n$ indexed by $n\in\mathbb Z$
and adjoin two points $a^-$ and $a^+$. A set is open if it meets each copy
in an open set and satisfies the following two conditions. If it contains
$a^+$ it contains every $P_n$ for all sufficiently large $n$. If it
contains $a^-$ it contains every $P_n$ for all sufficiently small $n$.

For each integer $n$, identify corresponding points on the top edges of
$P_{2n}$ and $P_{2n+1}$, and identify corresponding points on the right
edges of $P_{2n-1}$ and $P_{2n}$. Give the resulting space the quotient
topology. Four consecutive planks are the four quadrants in one turn of
the corkscrew. The two inner sides of each quadrant alternate between
top and right edges as one goes around the deleted centre. Tails indexed by full turns and tails indexed by individual
quadrants give the same neighbourhoods at the two ends.

## Description

The corkscrew is [regular](regular.md), but every continuous real
function [takes the same value at both ends](results/ideal-values.md).
Each [quadrant is a closed copy of the deleted plank](results/closed-plank.md).
Its [right edge](results/right-edge.md) is an infinite closed discrete
subspace. The quadrant also obstructs [countable paracompactness](countably-paracompact.md),
although the corkscrew is [countably metacompact](countably-metacompact.md)
and [pseudocompact](pseudocompact.md).
