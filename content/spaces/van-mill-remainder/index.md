---
name: Van Mill's Hilbert cube remainder
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.VanMillCubes.nontrivial'
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.VanMillCubes.nontrivial
lean:
  type: TopologyByExample.VanMillCubes.Space
  module: TopologyByExample.Theorems.UnknotVanMill
forms:
  subject: Van Mill's Hilbert cube remainder
references:
  - {source: van-mill-2008-rigid-open, locator: '§3, after Proposition 3.1'}
---
## Definition

Let $Q=[0,1]^{\mathbb N}$ be the [Hilbert cube](../hilbert-cube/index.md).
Choose a dense sequence $(f_m)$ in $C(Q,Q)$ with the uniform topology
and distinct numbers $t_{m,n}\in[0,1]$ for $(m,n)\in\mathbb N^2$.
Define $e_{m,n}\colon Q\to Q$ by taking the first $3n$ coordinates of
$f_m(x)$ and appending, in order, the triples
$$
  (0,t_{m,n},x_0),\ (0,t_{m,n},x_1),\ (0,t_{m,n},x_2),\ \ldots.
$$
**Van Mill's Hilbert cube remainder** is the subspace
$$
  Y=Q\setminus\bigcup_{m,n} e_{m,n}(Q).
$$

## Description

The removed cubes form a [$Q$-dense collection](results/dense-collection.md).
By the [matching theorem](../../theorems/hilbert-cube-dense-collections.md),
the choices of the sequence and the labels give homeomorphic remainders.
The remainder is [dense in the cube](results/dense.md),
[contractible](contractible.md) and
[countable dense homogeneous](countable-dense-homogeneous.md).
It is [completely metrizable](completely-metrizable.md) and
[second countable](second-countable.md), but
[nowhere locally compact](nowhere-locally-compact.md).

It has a [dense connected rigid open subspace](results/rigid-open-subspace.md).
This subspace [fails countable dense homogeneity](results/open-subspace-not-cdh.md),
and the remainder itself [fails strong local homogeneity](strongly-locally-homogeneous.md).
