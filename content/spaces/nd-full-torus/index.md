---
name: '$\alpha$-topology on the torus'
family: nowhere-dense-deletions
hypothesis: [continuum-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, connected, square, compact]
order: 7
witness:
  X: 'Circle × Circle'
  κ: 'Cardinal.continuum'
witness_proofs:
  group: 'TopologyByExample.ThinDeletion.torus_group'
  square: TopologyByExample.ThinDeletion.torus_square
  continuum-bound: 'le_rfl'
  cdh: 'TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.torus_bihomogeneous'
  uncountable: 'TopologyByExample.ThinDeletion.torus_large'
  polish: 'TopologyByExample.ThinDeletion.torus_polish'
  crowded: 'TopologyByExample.ThinDeletion.torus_perfect'
example: '$(\mathbb T^2)_{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'the torus with unrestricted nowhere dense deletions'
---
## Definition

Take the [torus](../torus/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\mathfrak c$.

## Description

This [connected](../../families/nowhere-dense-deletions/values/connected.md),
[pseudocompact](../../families/nowhere-dense-deletions/values/pseudocompact.md) space has
[only finite compact subsets](../../families/nowhere-dense-deletions/values/anticompact.md).
Every closed set is a [$G_\delta$](../../families/nowhere-dense-deletions/values/gdelta-space.md),
and [tightness is countable](../../families/nowhere-dense-deletions/values/countable-tightness.md).
