---
name: Subspaces of van Douwen’s space
parameters: 'a labelled maximal almost-disjoint family $(\mathcal A,L)$ and a subset $S\subseteq\mathbb N$'
conditions:
  - {id: proper, statement: '$S$ is a proper subset of $X$', lean: 'S ≠ Set.univ'}
  - {id: dense, statement: '$S$ is dense in $X$', lean: '(Dense S)'}
  - {id: nondense, statement: '$S$ is not dense in $X$', lean: '¬ Dense S'}
lean:
  binders: '(d : TopologyByExample.MADSlicing.LabelledFamily) (S : Set (TopologyByExample.VanDouwen.Space d))'
  space: '↥S'
  module: TopologyByExample.Spaces.VanDouwenAlpha
references:
  - source: van-douwen-1993-anti-hausdorff
    locator: 'Sections 5–7, pp. 149–155'
    note: 'The construction of the space and the labelling of a maximal almost-disjoint family.'
  - source: xu-xu-ji-qiu-2026-kernel-retracts
    locator: 'Theorem 3.1 and Proposition 3.3, pp. 3–4'
    note: 'The labelling with each label represented on positive sets, the topology and the finite cover of each proper closed set.'
forms:
  subject: a subspace of van Douwen’s space
---
## Definition

Let $\mathcal A$ be an infinite family of infinite subsets of $\mathbb N$.
Suppose distinct members meet in finite sets and every infinite subset of
$\mathbb N$ meets some member in an infinite set. Call the members of
$\mathcal A$ *branches*. A set is *positive* if infinitely many branches
meet it in infinite sets.

Choose a labelling $L:\mathcal A\to\mathbb N$ such that every positive
set meets infinitely many branches of each label in infinite sets.
Such a [labelled family exists](../../theorems/countable-slicing-of-mad-family.md).
Give $\mathbb N$ the topology of
[van Douwen’s space](../../spaces/van-douwen-space/index.md) $X$, with
closed subbase
$$
B\cup\{L(A)\}\qquad(A\in\mathcal A,\ B\subseteq A).
$$
Write $P_A=A\cup\{L(A)\}$. Give $S\subseteq X$ the subspace topology.

## Description

[Density](results/density.md) determines which subspaces are
[Hausdorff](results/hausdorff.md). A non-dense subspace has
[only finitely many non-isolated points](results/isolated.md).
A dense subspace is [hyperconnected](values/hyperconnected.md)
and [splits into two dense sets](results/partition.md).

Every subspace has [property $\alpha_4$](values/alpha-4.md).
The [second countable](results/second-countable.md) subspaces and the
[$\alpha_3$ subspaces](results/alpha-3.md) are precisely the non-dense ones.

The square is [KC exactly when $S$ is proper](results/square.md).
In particular, [deleting one point](../../spaces/punctured-van-douwen/index.md)
gives a [Fréchet–Urysohn](values/frechet-urysohn.md) space with a
[KC square](values/kc-square.md) that is [not sober](values/not-sober.md).
