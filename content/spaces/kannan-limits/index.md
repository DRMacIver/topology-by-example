---
name: Two Kannan–Rajagopalan–Hart spaces with common limits
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.KannanLimits.Space
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle02
forms:
  subject: the space of two Kannan–Rajagopalan–Hart copies with common limits
---
## Definition

Take disjoint copies $K_0,K_1$ of the
[Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md) $K$.
Let $r_n$ be the root of $T_n$ in $K_0$ for $n\in\mathbb N$.
Declare $U$ open if its trace on each copy is open and, whenever $U$
meets $K_1$, it contains all but finitely many $r_n$.

## Description

The sequence $(r_n)$ converges to every point of $K_1$, so this
[$T_1$ space](t1.md) has [no finite bound on its covering dimension](finite-dimensional.md).
Nevertheless it has only [countably many continuous self-maps](countable-endomorphisms.md).
