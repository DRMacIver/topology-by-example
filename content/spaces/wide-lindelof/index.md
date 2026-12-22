---
name: Hereditarily Lindelöf rows of a Cantor cube
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WideLindelof.Space required_pos_ch
  module: TopologyByExample.Spaces.WideLindelof
forms:
  subject: the space of rows of the Cantor cube
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Put
$I=\omega_1$ and $J=\mathcal P(I)$. Call the elements of $J$ columns
and the points of $\{0,1\}^J$ rows. Give the cube its usual product
topology. For $a<\omega_1$ and $s\subseteq a$, the **cone** of
height $a$ with stem $s$ consists of the columns $z$ with $z\cap a=s$.

A **condition** is a finite list of requirements, each prescribing
a bit on a whole cone. A row realizes a condition if it meets all
its requirements. Two conditions are compatible if some row realizes
both. Say a row **decides** a family of conditions if it realizes a
member of the family or realizes a condition incompatible with every
member.

[Choose rows](results/rows.md) $u_\beta$ for $\beta<\omega_1$ so that

* every condition realizable by any row is realized by some $u_\beta$,
* for every countable family of conditions, all sufficiently late
  $u_\beta$ decide the family.

Take $X=\{u_\beta:\beta<\omega_1\}$ with the subspace topology.

## Description

The space is [hereditarily Lindelöf](hereditarily-lindelof.md), yet
its [weight exceeds the continuum](weight-at-most-c.md).
