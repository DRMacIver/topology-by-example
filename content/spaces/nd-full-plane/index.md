---
name: '$\alpha$-topology on the Euclidean plane'
family: nowhere-dense-deletions
hypothesis: [continuum-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, connected, square, sigma-compact, noncompact]
order: 5
witness:
  X: 'ℝ × ℝ'
  κ: 'Cardinal.continuum'
witness_proofs:
  group: 'TopologyByExample.ThinDeletion.plane_group'
  square: TopologyByExample.ThinDeletion.plane_square
  continuum-bound: 'le_rfl'
  cdh: 'TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.plane_bihomogeneous'
  noncompact: 'TopologyByExample.ThinDeletion.plane_noncompact'
example: '$(\mathbb R^2)_{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'the Euclidean plane with unrestricted nowhere dense deletions'
---
## Definition

Take the [Euclidean plane](../plane/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\mathfrak c$.

## Description

The topology is the [unrestricted refinement](../../families/nowhere-dense-deletions/results/comparison.md).
It is [connected](../../families/nowhere-dense-deletions/values/connected.md) and
[countably tight](../../families/nowhere-dense-deletions/values/countable-tightness.md).
A [closed discrete subspace of size continuum](../../families/nowhere-dense-deletions/values/closed-discrete-continuum.md)
coexists with [separability](../../families/nowhere-dense-deletions/values/separable.md).
