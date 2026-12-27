---
name: Bounded nowhere dense deletions
aliases: ['Cardinal bounds on the $\alpha$-topology']
parameters: 'a space $X$ and a cardinal $\kappa$, with deletion bound $\lambda=\max(\aleph_0,\kappa)$'
conditions:
  - id: countable-bound
    statement: '$\kappa=\aleph_0$'
    lean: 'κ = Cardinal.aleph0'
    implies: [below-continuum]
    implies_proof: TopologyByExample.ThinDeletion.countable_below h_countable_bound
  - id: below-continuum
    statement: '$\kappa<\mathfrak c$'
    lean: 'κ < Cardinal.continuum'
  - id: uncountable-bound
    statement: '$\aleph_0<\kappa$'
    lean: 'Cardinal.aleph0 < κ'
  - id: aleph-one-bound
    statement: '$\kappa=\aleph_1$'
    lean: 'κ = Cardinal.aleph 1'
    implies: [uncountable-bound]
    implies_proof: 'Cardinal.aleph0_lt_aleph_one.trans_eq h_aleph_one_bound.symm'
  - id: continuum-bound
    statement: '$\mathfrak c\le\kappa$'
    lean: 'Cardinal.continuum ≤ κ'
    implies: [uncountable-bound]
    implies_proof: TopologyByExample.ThinDeletion.full_large h_continuum_bound
  - id: nonempty
    statement: '$X$ is nonempty'
    lean: Nonempty X
  - id: nontrivial
    statement: '$X$ has at least two points'
    lean: Nontrivial X
    implies: [nonempty]
  - id: uncountable
    statement: '$X$ is uncountable'
    lean: Uncountable X
    implies: [nontrivial]
  - id: crowded
    statement: '$X$ has no isolated points'
    lean: PerfectSpace X
  - id: hausdorff
    statement: '$X$ is Hausdorff'
    lean: T2Space X
  - id: regular
    statement: '$X$ is regular'
    lean: RegularSpace X
  - id: first-countable
    statement: '$X$ is first countable'
    lean: FirstCountableTopology X
  - id: perfectly-normal
    statement: '$X$ is perfectly normal'
    lean: PerfectlyNormalSpace X
  - id: metrizable
    statement: '$X$ is metrizable'
    lean: TopologicalSpace.MetrizableSpace X
    implies: [regular, hausdorff, first-countable, perfectly-normal]
  - id: baire
    statement: '$X$ is Baire'
    lean: BaireSpace X
  - id: separable
    statement: '$X$ is separable'
    lean: TopologicalSpace.SeparableSpace X
  - id: hereditarily-lindelof
    statement: '$X$ is hereditarily Lindelöf'
    lean: HereditarilyLindelofSpace X
  - id: second-countable
    statement: '$X$ has a countable base'
    lean: SecondCountableTopology X
    implies: [separable, hereditarily-lindelof]
  - id: polish
    statement: '$X$ is Polish'
    lean: PolishSpace X
    implies: [second-countable, metrizable, baire]
  - id: cdh
    statement: '$X$ is countable dense homogeneous'
    lean: TopologyByExample.CountableDenseHomogeneousSpace X
  - id: group
    statement: '$X$ admits a compatible topological group structure'
    lean: TopologyByExample.AdmitsTopologicalGroupStructure X
  - id: bihomogeneous
    statement: '$X$ is bihomogeneous'
    lean: TopologyByExample.BihomogeneousSpace X
  - id: connected
    statement: '$X$ is connected'
    lean: PreconnectedSpace X
  - id: square
    statement: '$X$ is homeomorphic to the square of a nontrivial crowded connected locally connected Polish space'
    lean: (TopologyByExample.ThinDeletion.IsSquare X)
  - id: zero-dimensional
    statement: '$X$ has a clopen base'
    lean: ZeroDimensionalSpace X
  - id: totally-separated
    statement: '$X$ is totally separated'
    lean: TotallySeparatedSpace X
  - id: compact
    statement: '$X$ is compact'
    lean: CompactSpace X
    implies: [sigma-compact]
  - id: sigma-compact
    statement: '$X$ is $\sigma$-compact'
    lean: SigmaCompactSpace X
  - id: noncompact
    statement: '$X$ is noncompact'
    lean: '¬CompactSpace X'
  - id: nowhere-locally-compact
    statement: 'no point of $X$ has a compact neighbourhood'
    lean: TopologyByExample.NowhereLocallyCompactSpace X
lean:
  binders: '(X : Type) [TopologicalSpace X] (κ : Cardinal.{0})'
  space: TopologyByExample.ThinDeletion.Space X κ
  module: TopologyByExample.Spaces.ThinDeletionStudy
references:
  - source: njastad-1965-nearly-open
    locator: '§§1–3, pp. 961–967, especially Propositions 4–6 and 8–10'
    note: 'The unrestricted deletion topology and its class. Bounding the size of a deletion gives intermediate refinements.'
  - source: njamcul-pavlovic-2023-ideal-expansion
    locator: '§2, p. 2, and §4, Theorem 2'
    note: 'Refinement by an ideal and the role of regular open sets.'
---
## Definition

Use the same points as $X$. A base for $X_\kappa$ consists of
$$
  U\setminus N,\qquad
  U\text{ open in }X,\quad N\text{ nowhere dense in }X,\quad |N|\le\lambda.
$$
Finite unions of allowed deletions are allowed, so these sets are
closed under finite intersections. Every original open set remains
open. The [topologies increase with the bound](results/comparison.md).
At $|X|\le\kappa$ one obtains the
[nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
$X^\alpha$.

## Description

The refinement leaves the [dense sets](results/density.md) unchanged.
All homeomorphisms of $X$ [still act](results/symmetries.md), so
[countable dense homogeneity](values/countable-dense-homogeneous.md)
persists. In the [plane with countable deletions](../../spaces/nd-countable-plane/index.md)
a punctured line witnesses [uncountable tightness](results/plane.md).

For any uncountable Polish $X$ the
[tightness](results/tightness.md) rises through the successors
$\lambda^+$ for $\kappa<\mathfrak c$, then drops to $\aleph_0$.
At that same [threshold](results/thresholds.md), every nowhere dense
set becomes closed, every closed set becomes a $G_\delta$ and a closed
discrete subset of size $\mathfrak c$ appears. In contrast, the
[Lindelöf degree](results/covering.md) grows with the bound and
then stays at $\mathfrak c$.

The same bound controls
[countable metacompactness](results/countable-metacompactness.md)
and [subparacompactness](results/subparacompactness.md).
For the [plane with bound $\aleph_1$](../../spaces/nd-aleph-one-plane/index.md),
[local connectedness](../../spaces/nd-aleph-one-plane/locally-connected.md)
holds exactly when the continuum hypothesis fails.
