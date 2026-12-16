---
name: Integer grid of Kannan–Rajagopalan–Hart spaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KannanGrid.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle10
forms:
  subject: the integer grid of Kannan–Rajagopalan–Hart spaces
---
## Definition

Let $K$ be the [Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md)
and let $r_i$ denote the root of its tree $T_i$. Take the topological
sum of copies of $K$ indexed by $(m,n)\in\mathbb Z^2$. At each of six
marked positions identify points in different copies according to
the following rule.

* At $r_0$ and at $r_1$ identify copies with the same $m$.
* At $r_2$ and at $r_3$ identify copies with the same $n$.
* At $r_4$ and at $r_5$ identify copies with the same $m+n$.

Positions in $K$ are never identified with one another. Give the
resulting set the quotient topology.

## Description

This [Hausdorff space](t2.md) has
[countably many continuous self-maps](countable-endomorphisms.md).
Its [nonconstant self-maps](results/self-maps.md) come from integral
scalings and translations of the grid. A unit translation gives a
[homeomorphism of infinite order](torsion-homeomorphism-group.md).
