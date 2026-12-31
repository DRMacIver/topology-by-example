---
name: The branching fence without its endpoint
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchingFence.OpenFence
  module: TopologyByExample.Spaces.OpenFence
forms:
  subject: the branching fence without its endpoint
---
## Definition

For each $n\in\mathbb N$ take an isolated point $e_n$ and vertices
$v_{n,w}$ indexed by the finite words $w$ of real numbers, including
the empty word. Give $v_{n,w}$ the least open neighbourhood
$$
P_{n,w}=\{e_n,e_{n+1}\}\cup\{v_{n,u}:u\text{ is a suffix of }w\}.
$$
A word is among its own suffixes. Every vertex in $P_{n,w}$ has its
specified neighbourhood inside $P_{n,w}$, since a suffix of a suffix
is a suffix. These sets and the isolated singletons form a basis.

## Description

The space is [locally finite](locally-finite.md), but every nonempty
closed set is [uncountable](results/closed-sets.md).
Consecutive isolated points occur together in the least neighbourhood
of a vertex. This forces every continuous real function to be
[constant](strongly-connected.md), even though the infinitely many
open singletons give [infinitely many pairwise disjoint open sets](countably-many-regular-open-sets.md).
