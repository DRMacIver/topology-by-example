---
name: Uncountable cofinite sum of left rays
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableLeftRays.Space
  module: TopologyByExample.Spaces.UncountableLeftRays
forms:
  subject: the uncountable cofinite sum of left rays
---
## Definition

Let $X=\mathbb R\times\omega_1$. Give each row
$R_i=\{i\}\times\omega_1$ the
[left ray topology](../left-ray-omega-one/index.md). A nonempty
subset of $X$ is open if its trace on each row is open there and
it contains all but finitely many rows in full. Include the empty
set as well. These conditions are preserved by finite intersections
and by unions containing a nonempty member.

Each row is closed, since its complement is open. The topology
on a row is exactly the stated one, since any open subset of a row
extends to an open set by adjoining all other rows.

In particular every countable family of nonempty open sets contains
a common row. Only countably many indices are exceptional for even
one member.
