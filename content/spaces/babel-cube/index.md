---
name: Babel cube
aliases:
- product of all finite T₀ spaces
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.BabelCube
  module: TopologyByExample.Spaces.SetTheoretic.Bundle11
forms:
  subject: the Babel cube
references:
- {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2", note: "finite spaces have the weak homotopy types of finite simplicial complexes"}
- {source: barmak-2011-finite-spaces, locator: "Chapter 1", note: "background on finite spaces"}
---
## Definition

Let $\mathcal{F}$ be a set of representatives of the homeomorphism classes of nonempty finite
T₀ spaces. The **Babel cube** is the product
$$\mathcal{B} = \prod_{X \in \mathcal{F}} X$$
with the product topology. A finite set carries only finitely many topologies, so $\mathcal{F}$ is
countable.

## Description

The name refers to Borges's story *The Library of Babel*, a library containing every possible book
of a fixed format: the Babel cube contains every nonempty finite T₀ space as a factor.

The Babel cube is [second countable](second-countable.md), and it is [spectral](spectral.md): it
is compact and sober, and its compact open sets form a base closed under finite intersections.
Every nonempty finite T₀ space is [a retract of it](results/finite-retracts.md), and
[its subspaces are, up to homeomorphism, exactly the second-countable T₀ spaces](results/universal-embedding.md).
Through the retracts, the discrete two-point space shows that it is [not connected](connected.md)
and the [pseudocircle](../pseudocircle/index.md) that it is [not normal](normal.md). The
pseudocircle factor also shows that it is [not semiregular](semiregular.md) and
[not extremally disconnected](extremally-disconnected.md), and its fixed-point-free
self-homeomorphism that the Babel cube is [not rigid](rigid.md). Infinitely many of its factors
are disconnected, so it is [not locally connected](locally-connected.md). It has
[no countable dispersion set](has-countable-dispersion-set.md).

A point has a locally closed singleton
[exactly when all but finitely many of its coordinates are closed points](results/td-points.md).
Some points are not of this kind, so the Babel cube is [not $T_D$](t-d.md), hence not T₁, since
[T₁ spaces are $T_D$](../../theorems/t1-implies-t-d.md), and it is
[not a door space](door.md).

The Babel cube is strongly self-similar. It is
[homeomorphic to its countable power](results/power.md) and to
[its product with any countable product of nonempty finite T₀ spaces](results/product-with-finite-spaces.md);
[every point has a base of open neighbourhoods homeomorphic to it](results/open-copies.md), and
[every nonempty compact open subset is homeomorphic to it](results/compact-open-sets.md). Even so,
its lattice of compact open subsets is
[not homogeneous](results/non-homogeneous-compact-open-lattice.md), and it contains
[infinite ascending specialisation chains](results/specialisation-chains.md). It is homeomorphic to
[the product of the Cantor set and the connected Babel cube](results/cantor-decomposition.md), so
[its components are copies of the connected Babel cube](results/components.md) and
[its space of components is the Cantor set](results/component-space.md). Among nonempty
second-countable spectral spaces, it is
[characterised by finite-factor exhaustion and having every nonempty finite T₀ space as a direct
factor](results/brouwer-characterisation.md).

The product of the connected factors alone is the
[connected Babel cube](../connected-babel-cube/index.md). Each of the two spaces is homeomorphic to
a subspace of the other ([the connected cube in the Babel cube](results/embeds-connected-cube.md),
[the Babel cube in the connected cube](../connected-babel-cube/results/embeds-babel-cube.md)), but
[they are not homeomorphic](results/not-homeomorphic-connected-cube.md).

The product of one copy of every nonempty finite space, T₀ or not, is
[homeomorphic to the product of the Babel cube with an indiscrete space of cardinality $\mathfrak{c}$](../babel-cube-indiscrete/results/all-finite-spaces.md),
the [product of the Babel cube and the indiscrete continuum](../babel-cube-indiscrete/index.md).
