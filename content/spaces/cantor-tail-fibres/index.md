---
name: Cantor space with tails of discrete fibres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorTailFibres.Space
  module: TopologyByExample.Spaces.CantorTailFibres
forms:
  subject: Cantor space with tails of discrete fibres
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be ordinary Cantor space. Adjoin to $C$
for each $y\in C$ a discrete fibre $D_y=\{(y,j):j\in\mathbb N\}$,
disjoint from $C$ and all other fibres. Make all added points isolated.
At each $x\in C$ take basic neighbourhoods
$$
B(x,U,m)=U\cup\{(y,j):y\in U\setminus\{x\},\ j\ge m\},
$$
where $U$ is an open neighbourhood of $x$ in $C$ and $m\in\mathbb N$.

Two such sets at $x$ intersect in the basic set obtained by intersecting
their open sets and taking the larger cutoff. At $z\in U\setminus\{x\}$,
the basic set $B(z,U\setminus\{x\},m)$ lies inside $B(x,U,m)$.
These sets therefore define a topology.

## Description

The height cutoff permits a [symmetric system of local bases](semimetrizable.md).
The space is also [submetrizable](submetrizable.md).
Yet the compact core $C$ has no compact enlargement of countable
character, so the space is [not of countable type](countable-type.md).
