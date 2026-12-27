---
name: '$\alpha$-topology on Baire space'
family: nowhere-dense-deletions
hypothesis: [continuum-bound, polish, uncountable, crowded, cdh, group, bihomogeneous, totally-separated, zero-dimensional, nowhere-locally-compact, noncompact]
order: 8
witness:
  X: 'ℕ → ℕ'
  κ: 'Cardinal.continuum'
witness_proofs:
  group: 'TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure'
  continuum-bound: 'le_rfl'
  cdh: 'TopologyByExample.PolishSpaces.baireSpace_countableDenseHomogeneous'
  bihomogeneous: 'TopologyByExample.ThinDeletion.baire_bihomogeneous'
  uncountable: 'TopologyByExample.ThinDeletion.baire_large'
  crowded: 'TopologyByExample.ThinDeletion.baire_perfect'
  nowhere-locally-compact: 'TopologyByExample.CountableDeletion.baire_nowhere'
  noncompact: 'TopologyByExample.CountableDeletion.baire_noncompact'
example: '$(\mathbb N^{\mathbb N})_{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.ThinDeletionStudy
forms:
  subject: 'Baire space with unrestricted nowhere dense deletions'
---
## Definition

Take [Baire space](../baire-space/index.md) with the
[bounded nowhere dense deletion topology](../../families/nowhere-dense-deletions/index.md)
for $\kappa=\mathfrak c$.

## Description

The space is [Baire](../../families/nowhere-dense-deletions/values/baire.md) and
[countable dense homogeneous](../../families/nowhere-dense-deletions/values/countable-dense-homogeneous.md).
It is [nodec](../../families/nowhere-dense-deletions/values/nodec.md) and
[countably tight](../../families/nowhere-dense-deletions/values/countable-tightness.md),
with [Lindelöf degree $\mathfrak c$](../../families/nowhere-dense-deletions/results/covering.md).
