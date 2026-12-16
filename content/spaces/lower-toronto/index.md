---
name: Initial intervals with finite deletions on $\omega_1$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LowerToronto.Space
  module: TopologyByExample.Spaces.General.Bundle18
forms:
  subject: the topology of initial intervals with finite deletions on $\omega_1$
---
## Definition

On the set of countable ordinals, let a basic neighbourhood of $x$
be $[0,x]\setminus F$ for any finite $F$ not containing $x$.
Equivalently, a set $U$ is open if $[0,x]\setminus U$ is finite
for each $x\in U$. Indeed, at every point $y$ of the indicated
neighbourhood the corresponding set $[0,y]\setminus F$ is contained
in it.

## Description

The space is [Toronto](toronto.md) and [scattered](scattered.md).
The finite ordinals are
[isolated](results/finite-ordinals.md), yet their sequence
[converges to every infinite ordinal](results/convergence.md).
This gives two
[disjoint cozero sets with intersecting closures](f-space.md)
and two [compact saturated sets with noncompact intersection](coherent.md).
