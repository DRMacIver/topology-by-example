---
name: "Roy's lattice subspace"
aliases: []
cross_ids:
  steen-seebach: [127]
  pi-base: S000124
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyLattice.Point
  module: TopologyByExample.Spaces.RoyLattice
forms:
  subject: "Roy's lattice subspace"
references:
  - {source: steen-seebach-2e, locator: 'Examples 126–127, pp. 143–145'}
  - {source: tzannes-1994-roy, locator: 'p. 556', note: 'Positive levels and the neighbourhoods at the lowest line.'}
  - {source: pi-base, locator: S000124, note: 'Identifies this space with book Example 127 and refers to S000123 for the ambient topology.'}
---
## Definition

Remove the ideal point $\omega$ from [Roy's lattice space](../roy-lattice-space/index.md)
and give the remaining points their subspace topology. On each positive
line $i$ the horizontal coordinates form a dense subset $C_i$ of $\mathbb Q$.
The sets $C_i$ are pairwise disjoint. A basic neighbourhood cuts out a
common open interval on line $i$ alone when $i$ is even, and on line $i$
and its adjacent positive lines when $i$ is odd.

## Description

Projection to the horizontal coordinate makes this space
[submetrizable](submetrizable.md) and [totally separated](totally-separated.md).
The neighbourhoods on the two lowest lines show that it is
[not semiregular](semiregular.md).
