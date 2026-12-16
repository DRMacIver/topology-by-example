---
name: Continuum power of the Sierpiński space
aliases: [Scott topology on the power set of a set of size continuum]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SierpinskiPower.Space
  module: TopologyByExample.Theorems.DomainTheory.Bundle06
forms:
  subject: the continuum power of the Sierpiński space
---
## Definition

Let $I=\mathcal P(\mathbb N)$ and take the product of copies of the
[Sierpiński space](../sierpinski-space/index.md) indexed by $I$. Identify
a point with the subset of coordinates where it takes the value $1$,
the open point. A basic open set consists of all subsets of $I$ containing
a prescribed finite set.

## Description

The specialisation order is inclusion. This [compact](compact.md)
[$B$-space](b-space.md) [contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
At the greatest point there are countably many converging sequences from
which no convergent set can meet infinitely many rows, so
[$\alpha_4$ fails](alpha-4.md).
