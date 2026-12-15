---
name: Connected Babel cube
aliases:
- product of all connected finite spaces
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
finite topological spaces. The **connected Babel cube** is the product
$$\mathcal{C} = \prod_{X \in \mathcal{K}} X$$
with the product topology. A finite set carries only finitely many topologies, so $\mathcal{K}$ is
countable. It is the product of the connected factors of the [Babel cube](../babel-cube/index.md).

## Description

The connected Babel cube is [compact](compact.md) and [second countable](second-countable.md). It
is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and
[every continuous map from it to a T₁ space is constant](results/maps-to-t1-spaces.md); in
particular every continuous real-valued function on it is constant. Every nonempty connected finite
space is [a retract of it](results/finite-retracts.md). So it is [not T₀](t0.md) and
[not normal](normal.md), and since the [pseudocircle](../pseudocircle/index.md) is a retract it is
[not simply connected](simply-connected.md). It is also
[not semilocally simply connected](semilocally-simply-connected.md): some point has no
neighbourhood all of whose loops are nullhomotopic in the whole space.

It is [arc connected](arc-connected.md) and [locally arc connected](locally-arc-connected.md),
[coherent](coherent.md) and [a Baire space](baire.md), but
[not semiregular](semiregular.md), and it has
[no countable dispersion set](has-countable-dispersion-set.md). It is
[a continuous image of the unit interval](results/interval-image.md), and
[its subspaces are, up to homeomorphism, exactly the second-countable spaces with at most $\mathfrak{c}$ points](results/universal-embedding.md).

Like the Babel cube it is self-similar: it is
[homeomorphic to its countable power](results/power.md) and to
[its product with any countable product of nonempty connected finite spaces](results/product-with-finite-spaces.md),
and [every point has a base of open neighbourhoods homeomorphic to it](results/open-copies.md).

Its [fundamental group is the product of those of its factors](results/fundamental-group.md). The
images of the fundamental groups of the open neighbourhoods of a point
[intersect trivially](results/local-loops.md), yet each contains
[the product of all but finitely many of the factors' fundamental groups](results/local-direct-factor.md).
