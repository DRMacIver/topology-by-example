---
name: Countable rows with cofinite tails
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteLevels.Space
  module: TopologyByExample.Spaces.CofiniteLevels
forms:
  subject: the space of countable rows with cofinite tails
---
## Definition

On $X=\mathbb N\times\mathbb N$ write
$$
R_n=\{n\}\times\mathbb N,\qquad T_n=\bigcup_{i\ge n}R_i.
$$
A set $U$ is open if, for every $x\in U\cap R_n$, the set
$T_n\setminus U$ is finite. This condition passes to arbitrary
unions and finite intersections. Equivalently, the nonempty open sets
are the tails $T_n$ with finitely many points deleted. Indeed, take
$n$ least with $U\cap R_n\ne\emptyset$.

## Description

The space is [$T_1$](t1.md) and [hyperconnected](hyperconnected.md).
It has [countably many open sets](countably-many-open-sets.md)
and [no infinite discrete subspace](no-infinite-discrete-subspace.md).
The order of the rows can be recovered from the topology, giving
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
