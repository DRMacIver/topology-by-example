---
name: Golomb sheets labelled by fans of increasing cardinality
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlephFans.Sheets
  module: TopologyByExample.Spaces.AlephFanSheets
forms:
  subject: the Golomb sheets labelled by fans of increasing cardinality
---
## Definition

Use the [fans of increasing cardinality](../aleph-fans/index.md)
as the space $Y$ of labels in the
[construction of labelled Golomb sheets](../labelled-golomb-sheets/index.md).
More explicitly, use one copy of the [Golomb space](../golomb-space/index.md)
per label, identifying all copies of each even integer. Denote a
point by $[t,y]$, where $t$ is a positive integer and $y\in Y$.

A set is open if its inverse image is open under each sheet map
$t\mapsto[t,y]$ and each layer map $y\mapsto[t,y]$. An open subset
$U$ of $Y$ gives an open strip
$$
S(U)=\{[t,y]:t\text{ odd},\ y\in U\}
$$
since the odd integers form a basic open progression.

## Description

The space is [superconnected](superconnected.md) and has
[countable closed pseudocharacter](countable-closed-pseudocharacter.md).
The roots on the layer over $1$ still belong to
[infinitely many distinct homeomorphism orbits](finitely-many-orbits.md).
