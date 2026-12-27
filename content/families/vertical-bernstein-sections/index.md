---
name: Vertical sections of Bernstein sets
parameters: 'a Bernstein set $X\subseteq V=\mathbb C\times\mathbb C^2$ and a set $S\subseteq\mathbb C$'
conditions:
  - id: connected
    statement: '$S$ is connected'
    lean: 'PreconnectedSpace S'
  - id: not-connected
    statement: '$S$ is not connected'
    lean: '¬PreconnectedSpace S'
  - id: locally-connected
    statement: '$S$ is locally connected'
    lean: 'LocallyConnectedSpace S'
  - id: not-locally-connected
    statement: '$S$ is not locally connected'
    lean: '¬LocallyConnectedSpace S'
  - id: sigma-connected
    statement: '$S$ is $\sigma$-connected'
    lean: 'TopologyByExample.RadialMore.SigmaConnected S'
  - id: not-sigma-connected
    statement: '$S$ is not $\sigma$-connected'
    lean: '¬TopologyByExample.RadialMore.SigmaConnected S'
  - id: baire
    statement: '$S$ is Baire'
    lean: 'BaireSpace S'
  - id: not-baire
    statement: '$S$ is not Baire'
    lean: '¬BaireSpace S'
  - id: controlled
    statement: '$X$ has a controlling group'
    lean: '(TopologyByExample.VerticalBernstein.Managed A.val)'
  - id: stable
    statement: '$0\notin S$ and every nonzero multiplier taking a point of $S$ into $S$ preserves $S$ in both directions'
    lean: '(TopologyByExample.VerticalBernstein.ScaleStable S)'
  - id: punctured
    statement: '$S=\mathbb C\setminus\{0\}$'
    lean: 'S = TopologyByExample.VerticalBernstein.nonzero'
    implies: [stable, connected, locally-connected, sigma-connected, baire]
    implies_proof: 'by subst S; first | exact TopologyByExample.VerticalBernstein.nonzero_stable | exact TopologyByExample.VerticalBernstein.nonzero_connected | exact TopologyByExample.VerticalBernstein.nonzero_local | exact TopologyByExample.VerticalBernstein.nonzero_sigma | exact TopologyByExample.VerticalBernstein.nonzero_baire'
lean:
  binders: '(A : TopologyByExample.CDHBernstein.Color TopologyByExample.VerticalBernstein.V) (S : Set ℂ)'
  space: '↥(TopologyByExample.VerticalBernstein.sectionSet A.val S)'
  module: TopologyByExample.Spaces.VerticalBernsteinStudy
forms:
  subject: a vertical section of a Bernstein set
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, ch. 15, Problem 2′, second question, p. 256 (385)'
    note: 'Countable dense homogeneity of homogeneous connected open subspaces.'
  - source: van-mill-reed-1990-open-problems
    locator: 'Watson, ch. 4, §10, Problem 65, p. 59 (133)'
    note: 'The existence question for a connected countable dense homogeneous space.'
---
## Definition

Write $V=\mathbb C\times\mathbb C^2$, let $z$ denote projection onto the
first coordinate and put $B=z^{-1}(0)$ and $H=V\setminus B$. Let
$X\subseteq V$ be a [Bernstein set](../bernstein-colors/index.md).
For any $S\subseteq\mathbb C$ give
$$
  Y_S=X\cap z^{-1}(S)
$$
the subspace topology. Write $Y=X\cap H$.

A *motion* is a homeomorphism of $V$ which, in both directions, takes
every holomorphic curve $\mathbb C\to V$ to a holomorphic curve.
It is *vertical* if $z\circ g=cz$ for some $c\in\mathbb C\setminus\{0\}$.
A group of motions is *admissible* if each member $g$ is vertical or
$z\circ g$ is nonconstant on $B$.

Say that $X$ has a *controlling group* if it is the first set of a
[complete triple](results/construction.md).

## Description

Projection onto $S$ is [open](results/projection.md).
The section and the base agree on [connectedness](results/connectedness.md),
[local connectedness](results/local-connectedness.md),
[$\sigma$-connectedness](results/closed-partitions.md) and
[the Baire property](results/category.md). For instance a
[countable dense base](results/countable.md) gives a non-Baire section.

Under [CH](../../axioms/ch.md) one can choose $X$ with a controlling
group. Then $X$ is [countable dense homogeneous](results/ambient.md).
The connected open subspace $Y$ is [homogeneous](values/homogeneous.md),
but [fails countable dense homogeneity](values/not-cdh.md).
Every homeomorphism of $Y$ [multiplies the first coordinate by a single
constant](results/scaling.md).
