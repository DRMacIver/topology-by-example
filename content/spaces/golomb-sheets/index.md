---
name: Golomb sheets joined at the even integers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GolombSheets.Space
  module: TopologyByExample.Spaces.GolombSheets
forms:
  subject: the joined Golomb sheets
---
## Definition

Take a copy of the [Golomb space](../golomb-space/index.md) for each
$i\in I=\mathcal P(\mathcal P(\mathcal P(\mathbb N)))$. For each even
positive integer, identify its copies in all the sheets. Give the resulting
set $X$ the quotient topology. Thus a subset of $X$ is open if and only
if its inverse image in every sheet is open in the Golomb space.

Write $p:X\to G$ for the projection to the Golomb space, which forgets
the sheet. It is continuous because its restriction to each sheet is the
identity in the integer coordinate. Write $O_i$ for the odd points in
sheet $i$. These are pairwise disjoint open sets, since the odd numbers
form the basic progression $1\bmod 2$.

## Description

The common even points make $X$ [superconnected](superconnected.md),
while the open sets $O_i$ force its
[density to exceed the continuum](density-at-most-c.md). The space has
[countable closed pseudocharacter](countable-closed-pseudocharacter.md)
and is [weakly Lindelöf](weakly-lindelof.md). It is neither
[almost Lindelöf](almost-lindelof.md) nor
[strongly star-Lindelöf](strongly-star-lindelof.md).
