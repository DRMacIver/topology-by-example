---
name: Open tails of a grid with a generic point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GenericTails.Space
  module: TopologyByExample.Spaces.GenericTails
forms:
  subject: the grid with open tails and a generic point
---
## Definition

Form $X$ by adjoining a point $g$ to $\mathbb N\times\mathbb N$. Write
$R_i=\{i\}\times\mathbb N$ and put
$$
T_n=\{g\}\cup\bigcup_{i\ge n}R_i.
$$
The open sets are the empty set and all sets containing some
$T_n$. The intersection of two nonempty open sets contains
the tail with the larger of their chosen indices. A nonempty
union of open sets contains any tail supplied by a nonempty member.

## Description

This [countable](countable.md) [$T_0$](t0.md) space is
[first countable](first-countable.md). Every nonempty open
set contains the [generic point](has-generic-point.md), so even
a countable intersection of dense open sets contains $g$.
[Compact sets](results/compact-sets.md)
meet each row in a finite set, making the space
[nowhere locally compact](nowhere-locally-compact.md).
