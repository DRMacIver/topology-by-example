---
name: Cofinite sum of left rays
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteLeftRays.Space
  module: TopologyByExample.Spaces.CofiniteLeftRays
forms:
  subject: the cofinite sum of left rays
---
## Definition

Take countably many disjoint rows $R_n$, each a copy of
$\omega_1$ with the [left ray topology](../left-ray-omega-one/index.md).
Call a nonempty set open if its trace on each row is open there
and it contains every row with sufficiently large index. Include
the empty set. The two conditions persist under finite intersections
and under unions with at least one nonempty member.

Each row is closed, since its complement contains all the other
rows. The induced topology is the given left ray topology, since
any open set of a row becomes open in the whole space upon adjoining
all the other rows.

## Description

All [compact subsets are countable](compact-sets-countable.md),
and all [discrete subspaces are finite](no-infinite-discrete-subspace.md).
Nevertheless the space is [not locally Lindelöf](locally-lindelof.md).
