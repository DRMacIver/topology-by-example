---
name: Fans with paired vertices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedFans.Space
  module: TopologyByExample.Spaces.PairedFans
forms:
  subject: the space of fans with paired vertices
---
## Definition

Take an apex $p$ and, for each $n\in\mathbb N$, a block consisting
of vertices $a_n,b_n$ and isolated leaves $c_{n,i,j}$ for
$i,j\in\mathbb N$. All these points are distinct.

Use the following neighbourhood bases.

* At $p$ take $p$ and, for all $n$ above a common bound, $a_n$
  and every leaf of block $n$.
* At $a_n$ take $a_n$ and all leaves $c_{n,i,j}$ with $j\ge f(i)$,
  for any $f\colon\mathbb N\to\mathbb N$.
* At $b_n$ take $b_n$ and all but finitely many leaves of block $n$.

Intersections at the same point are handled by increasing bounds
or combining finite exceptions. Each specified neighbourhood is
open, since a neighbourhood of $p$ includes all the leaves needed
by the vertices it contains.

## Description

The space is [countable](countable.md) and [$T_1$](t1.md).
Each pair of vertices has a countable outer base, giving
[pointwise countable type](pointwise-countable-type.md).
However, the compact set formed by $p$ and the vertices
$a_n$ lies in no compact set of countable character.
Thus the space is [not of countable type](countable-type.md).
