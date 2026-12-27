---
name: 'Euclidean plane with countable nowhere dense deletions'
family: nowhere-dense-deletions
hypothesis: [countable-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, connected, square, sigma-compact, noncompact]
order: 1
witness:
  X: 'ℝ × ℝ'
  κ: 'Cardinal.aleph0'
witness_proofs:
  group: 'TopologyByExample.ThinDeletion.plane_group'
  square: TopologyByExample.ThinDeletion.plane_square
  countable-bound: 'rfl'
  cdh: 'TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.plane_bihomogeneous'
  noncompact: 'TopologyByExample.ThinDeletion.plane_noncompact'
example: '$(\mathbb R^2)_{\aleph_0}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'the Euclidean plane with countable nowhere dense deletions'
---
## Definition

Take the [Euclidean plane](../plane/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\aleph_0$.

## Description

This space is [separable](../../families/nowhere-dense-deletions/values/separable.md),
[countable dense homogeneous](../../families/nowhere-dense-deletions/values/countable-dense-homogeneous.md)
and [hereditarily Lindelöf](../../families/nowhere-dense-deletions/values/hereditarily-lindelof.md).
A [punctured line](../../families/nowhere-dense-deletions/results/plane.md) shows why its
[tightness](../../families/nowhere-dense-deletions/results/tightness.md) is $\aleph_1$. Its
[weight and character](../../families/nowhere-dense-deletions/results/weight-countable.md) are $\mathfrak c$.
