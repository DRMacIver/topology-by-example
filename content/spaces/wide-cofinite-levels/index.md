---
name: Uncountable rows with cofinite tails
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WideCofiniteLevels.Space
  module: TopologyByExample.Spaces.WideCofiniteLevels
forms:
  subject: the space of uncountable rows with cofinite tails
---
## Definition

Put $X=\mathbb N\times\mathcal P(\mathbb N)$ and write
$T_n=\{(k,a)\in X:k\ge n\}$. A set $U$ is open if for every
$(n,a)\in U$ the set $T_n\setminus U$ is finite. This condition
is preserved by arbitrary unions and finite intersections.

## Description

Each [nonempty open set contains a whole tail](countable-pi-weight.md).
The tails are dense and have empty intersection, so the space
[is meagre](second-category.md). Yet it is [Volterra](volterra.md).
A nonempty $G_\delta$ misses only countably many points of some
tail, leaving points to spare in each of its uncountable rows.
