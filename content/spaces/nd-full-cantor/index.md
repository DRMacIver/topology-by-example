---
name: '$\alpha$-topology on Cantor space'
family: nowhere-dense-deletions
hypothesis: [continuum-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, totally-separated, zero-dimensional, compact]
order: 6
witness:
  X: 'ℕ → Bool'
  κ: 'Cardinal.continuum'
witness_proofs:
  group: 'TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure'
  continuum-bound: 'le_rfl'
  cdh: 'TopologyByExample.PolishSpaces.cantorSet_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.cantor_bihomogeneous'
  polish: 'TopologyByExample.ThinDeletion.cantor_polish'
  uncountable: 'TopologyByExample.ThinDeletion.cantor_large'
example: '$(2^{\mathbb N})_{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'Cantor space with unrestricted nowhere dense deletions'
---
## Definition

Take [Cantor space](../cantor-set/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\mathfrak c$.

## Description

Every [nowhere dense set is closed](../../families/nowhere-dense-deletions/values/nodec.md).
The space is [pseudocompact](../../families/nowhere-dense-deletions/values/pseudocompact.md),
[totally separated](../../families/nowhere-dense-deletions/values/totally-separated.md) and
[countably tight](../../families/nowhere-dense-deletions/values/countable-tightness.md).
It [fails Lindelöfness](../../families/nowhere-dense-deletions/values/not-lindelof.md).
