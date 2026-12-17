---
name: Connected Babel cube
aliases:
- product of all connected finite T₀ spaces
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.ConnectedBabelCube
  module: TopologyByExample.Spaces.BabelCube
forms:
  subject: the connected Babel cube
references:
- {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2", note: "finite spaces have the weak homotopy types of finite simplicial complexes"}
- {source: barmak-2011-finite-spaces, locator: "Chapter 1", note: "background on finite spaces"}
---
## Definition

Let $\mathcal{K}$ be a set of representatives of the homeomorphism classes of nonempty connected
finite T₀ spaces. The **connected Babel cube** is the product
$$\mathcal{C} = \prod_{X \in \mathcal{K}} X$$
with the product topology. A finite set carries only finitely many topologies, so $\mathcal{K}$ is
countable. Up to homeomorphism it is the product of the connected factors of the
[Babel cube](../babel-cube/index.md).

## Description

The connected Babel cube is [second countable](second-countable.md) and [spectral](spectral.md),
in particular compact and T₀. It is [injectively path connected](injectively-path-connected.md), hence path connected, and
[locally injectively path connected](locally-injectively-path-connected.md), and
[every continuous map from it to a T₁ space is constant](results/maps-to-t1-spaces.md); in
particular every continuous real-valued function on it is constant, so it is
[strongly connected](strongly-connected.md). Every nonempty connected finite T₀ space is
[a retract of it](results/finite-retracts.md), and
[its subspaces are, up to homeomorphism, exactly the second-countable T₀ spaces](results/universal-embedding.md).
It is [a continuous image of the unit interval](results/interval-image.md).

Not all of these injective paths can be taken to be homeomorphisms onto their images:
[two points are joined by a path that is a homeomorphism onto its image exactly when neither lies
in the closure of the other](results/embedded-arcs.md).
A point has a locally closed singleton
[exactly when all but finitely many of its coordinates are closed points](results/td-points.md).
Some points are not of this kind, so the connected Babel cube is [not $T_D$](t-d.md), hence not
T₁, since [T₁ spaces are $T_D$](../../theorems/t1-implies-t-d.md), and it is
[not a door space](door.md).

The [pseudocircle](../pseudocircle/index.md) factor shows that it is
[not semiregular](semiregular.md), and a fixed-point-free self-homeomorphism of the pseudocircle
shows that it is [not rigid](rigid.md) and
[does not have the fixed-point property](fixed-point-property.md). It is
[not semilocally simply connected](semilocally-simply-connected.md): some point has no
neighbourhood all of whose loops are nullhomotopic in the whole space. It has
[no countable dispersion set](has-countable-dispersion-set.md).

Like the Babel cube it is self-similar: it is
[homeomorphic to its countable power](results/power.md) and to
[its product with any countable product of nonempty connected finite T₀ spaces](results/product-with-finite-spaces.md),
and [every point has a base of open neighbourhoods homeomorphic to it](results/open-copies.md).
Every nonempty compact open subset is
[homeomorphic to a finite discrete product $D_n \times \mathcal{C}$](results/compact-open-sets.md),
so every nonempty connected compact open subset is homeomorphic to $\mathcal{C}$, whereas
disconnected compact open subsets exist. Its lattice of compact open subsets is
[not homogeneous](results/non-homogeneous-compact-open-lattice.md), and it contains
[infinite ascending specialisation chains](results/specialisation-chains.md).
Among second-countable spectral spaces, it is
[characterised by being nonempty and connected, having every single compact open subset depend on a
finite T₀ direct factor, and having every nonempty connected finite T₀ space as a direct
factor](results/brouwer-characterisation.md).
It and the Babel cube are each homeomorphic to a subspace of the other
([the Babel cube in the connected cube](results/embeds-babel-cube.md),
[the connected cube in the Babel cube](../babel-cube/results/embeds-connected-cube.md)), but
[they are not homeomorphic](../babel-cube/results/not-homeomorphic-connected-cube.md).

Its [fundamental group is the product of those of its factors](results/fundamental-group.md). The
images of the fundamental groups of the open neighbourhoods of a point
[intersect trivially](results/local-loops.md), yet each contains
[the product of all but finitely many of the factors' fundamental groups](results/local-direct-factor.md).

The product of one copy of every nonempty connected finite space, T₀ or not, is
[homeomorphic to the product of the connected Babel cube with an indiscrete space of cardinality $\mathfrak{c}$](../connected-babel-cube-indiscrete/results/all-connected-finite-spaces.md),
the [product of the connected Babel cube and the indiscrete continuum](../connected-babel-cube-indiscrete/index.md).
