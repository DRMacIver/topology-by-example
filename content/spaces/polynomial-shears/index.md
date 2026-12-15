---
name: Eventually zero sequences with a topology defined by polynomials
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PolynomialShears.Space
  module: TopologyByExample.Spaces.PolynomialShears
forms:
  subject: the space of eventually zero sequences with a topology defined by polynomials
---
## Definition

Let $X$ be the space of eventually zero real sequences, indexing
from zero. Use real polynomials in finitely many coordinates.
Call a polynomial *supported in* $U$ if it vanishes off $U$.

A nonempty set $U$ is open if it satisfies both conditions below.

1. For every $x\in U$ there is a polynomial $f$ supported in $U$
   with $f(x)=1$.
2. For every $N$ there are an integer $M\ge N$ and a polynomial
   $k$ supported in $U$, depending only on coordinates with index
   at least $N$, such that $k(x)=1$ whenever $x_i=1$ for
   $N\le i<M$.

The empty set is also open. For intersections of two open sets,
multiply the polynomials in each condition, using the larger of
the two upper bounds $M$ in the second. For a nonempty union, use
a polynomial from a member containing the given point in the first
condition, and from any nonempty member in the second.
The constant polynomial $1$ works for the whole space.

## Description

The second condition makes it possible to
[move points within any open set](results/shears.md) by polynomial
shears. The space is [strongly locally homogeneous](strongly-locally-homogeneous.md)
and [$T_1$](t1.md), but [not coherent](coherent.md).
