---
name: 'Euclidean plane with $\aleph_1$-bounded nowhere dense deletions'
family: nowhere-dense-deletions
hypothesis: [aleph-one-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, connected, square, sigma-compact, noncompact]
order: 9
witness:
  X: 'ℝ × ℝ'
  κ: 'Cardinal.aleph 1'
witness_proofs:
  group: 'TopologyByExample.ThinDeletion.plane_group'
  square: TopologyByExample.ThinDeletion.plane_square
  aleph-one-bound: 'rfl'
  cdh: 'TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.plane_bihomogeneous'
  noncompact: 'TopologyByExample.ThinDeletion.plane_noncompact'
example: '$(\mathbb R^2)_{\aleph_1}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'the Euclidean plane with $\aleph_1$-bounded nowhere dense deletions'
---
## Definition

Take the [Euclidean plane](../plane/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\aleph_1$.

## Description

This [separable](../../families/nowhere-dense-deletions/values/separable.md),
[countable dense homogeneous](../../families/nowhere-dense-deletions/values/countable-dense-homogeneous.md)
space always [fails Lindelöfness](../../families/nowhere-dense-deletions/values/not-lindelof.md).
The [continuum hypothesis](../../families/nowhere-dense-deletions/results/aleph-one.md) determines
[countable tightness](countable-tightness.md),
[the nodec property](nodec.md), [the $G_\delta$ property](gdelta-space.md)
and [the existence of a closed discrete set of size continuum](closed-discrete-continuum.md).
When it holds this is the [$\alpha$-topology on the plane](../nd-full-plane/index.md),
by the [comparison at the size of the space](../../families/nowhere-dense-deletions/results/comparison.md).
