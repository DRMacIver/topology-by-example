---
name: Babel cube
aliases:
- product of all finite spaces
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.BabelCube
  module: TopologyByExample.Spaces.BabelCube
forms:
  subject: the Babel cube
references:
- {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2", note: "finite spaces have the weak homotopy types of finite simplicial complexes"}
- {source: barmak-2011-finite-spaces, locator: "Chapter 1", note: "background on finite spaces"}
---
## Definition

Let $\mathcal{F}$ be a set of representatives of the homeomorphism classes of nonempty finite
topological spaces. The **Babel cube** is the product
$$\mathcal{B} = \prod_{X \in \mathcal{F}} X$$
with the product topology. A finite set carries only finitely many topologies, so $\mathcal{F}$ is
countable.

## Description

The name refers to Borges's story *The Library of Babel*, a library containing every possible book
of a fixed format: the Babel cube contains every nonempty finite space as a factor.

The Babel cube is [compact](compact.md) and [second countable](second-countable.md), being a
countable product of finite spaces. Every nonempty finite space is
[a retract of it](results/finite-retracts.md). Through these retracts, the indiscrete two-point
space shows that it is [not T₀](t0.md), the discrete two-point space that it is
[not connected](connected.md), and the [pseudocircle](../pseudocircle/index.md) that it is
[not normal](normal.md). The pseudocircle factor also shows that it is
[not semiregular](semiregular.md) and [not extremally disconnected](extremally-disconnected.md).
Infinitely many of its factors are disconnected, so it is
[not locally connected](locally-connected.md). It is [coherent](coherent.md) and
[of second category](second-category.md), and it has
[no countable dispersion set](has-countable-dispersion-set.md).

The Babel cube is strongly self-similar. It is
[homeomorphic to its countable power](results/power.md) and to
[its product with any countable product of nonempty finite spaces](results/product-with-finite-spaces.md);
[every point has a base of open neighbourhoods homeomorphic to it](results/open-copies.md), and
[every nonempty compact open subset is homeomorphic to it](results/compact-open-sets.md). It is
[the product of the Cantor set and the connected Babel cube](results/cantor-decomposition.md), so
[its components are copies of the connected Babel cube](results/components.md) and
[its space of components is the Cantor set](results/component-space.md).

The product of the connected factors alone is the
[connected Babel cube](../connected-babel-cube/index.md).
