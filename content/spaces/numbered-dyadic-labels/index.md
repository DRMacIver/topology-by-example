---
name: Blocks of labels in the dyadic double group with distinct multiplicities
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.NumberedDyadic.nonempty}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.NumberedDyadic.finiteRational}
lean:
  type: TopologyByExample.NumberedDyadic.Space
  module: TopologyByExample.Spaces.NumberedDyadic
forms:
  subject: the space of blocks of labels in the dyadic double group with distinct multiplicities
---
## Definition

Use the [fundamental group of the dyadic double](../dyadic-double/index.md) $W$ as
the label group in the [bounded ratio construction](../block-shift-labels/index.md).
Thus the words are sequences of blocks at some level $m$ with the
same restrictions on the first occupied block, the occupied positions
and the number of exceptional adjacent pairs. For an injection
$d:W\to\mathbb N$, all ratios of labels must lie in
$\{1\}\cup\{w:d(w)\le m\}$. Give the words the topology generated
by prescribing a label at a single position in a single block.
Let $B$ be the orbit space under simultaneous left translation.

Fix an injection $j:B\to\mathbb N$. Take
$$
X=\{(b,i):b\in B,\ 0\le i<j(b)+2,\ i\in\mathbb N\}
$$
with the topology induced by the projection $p:X\to B$. Its opens
are exactly the preimages of opens in $B$, which are closed under
arbitrary unions and finite intersections.

## Description

This [countable](countable.md), [ultraconnected](ultraconnected.md) space
is [locally compact](locally-compact.md) and [aspherical](aspherical.md).
Its [fundamental group](results/fundamental-group.md) is
[finitely generated](finitely-generated-fundamental-group.md), but its
[second homology](finitely-generated-homology.md) is not.
