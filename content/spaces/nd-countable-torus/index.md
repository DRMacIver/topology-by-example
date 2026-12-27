---
name: 'Torus with countable nowhere dense deletions'
family: nowhere-dense-deletions
hypothesis: [countable-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, connected, square, compact]
order: 3
witness:
  X: 'Circle × Circle'
  κ: 'Cardinal.aleph0'
witness_proofs:
  group: 'TopologyByExample.ThinDeletion.torus_group'
  square: TopologyByExample.ThinDeletion.torus_square
  countable-bound: 'rfl'
  cdh: 'TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.torus_bihomogeneous'
  uncountable: 'TopologyByExample.ThinDeletion.torus_large'
  polish: 'TopologyByExample.ThinDeletion.torus_polish'
  crowded: 'TopologyByExample.ThinDeletion.torus_perfect'
example: '$(\mathbb T^2)_{\aleph_0}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'the torus with countable nowhere dense deletions'
---
## Definition

Take the [torus](../torus/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\aleph_0$.

## Description

The space combines [connectedness](../../families/nowhere-dense-deletions/values/connected.md),
[pseudocompactness](../../families/nowhere-dense-deletions/values/pseudocompact.md) and
[countable dense homogeneity](../../families/nowhere-dense-deletions/values/countable-dense-homogeneous.md)
with [uncountable tightness](../../families/nowhere-dense-deletions/values/not-countable-tightness.md).
The second player can [win the $k$-Menger game](../../families/nowhere-dense-deletions/values/strategically-k-menger.md)
but [cannot win the Menger game with a Markov strategy](../../families/nowhere-dense-deletions/values/not-markov-menger.md).
