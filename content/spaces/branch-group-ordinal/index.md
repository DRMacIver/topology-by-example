---
name: 'Thin initial chains without lists on $\aleph_1$ letters'
family: branch-groups
hypothesis: [first, thin, unlisted]
hypothesis_phrase: '$|I|=\aleph_1$ and $B$ is thin but does not admit lists'
witness:
  I: TopologyByExample.OmegaOne
  B: TopologyByExample.ThinBranch.ordinals
witness_proofs:
  first: TopologyByExample.RankedP.omega_card
  thin: TopologyByExample.ThinBranch.ordinals_thin
  unlisted: TopologyByExample.ThinBranch.ordinals_unlisted
example: 'one enumeration of each nonzero countable ordinal'
example_name: 'the group from enumerations of countable ordinals'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.ThinBranchExamples
forms:
  subject: 'a group of thin initial chains without lists on $\aleph_1$ letters'
---
## Definition

Take a [group of initial chains](../../families/branch-groups/index.md)
with $|I|=\aleph_1$ and $B$ thin but admitting no lists. For
example, on $\omega_1$ take [one sequence](../../families/branch-groups/results/ordinals.md)
with range $\alpha$ for each nonzero countable ordinal $\alpha$.

## Description

This [Lindelöf](../../families/branch-groups/values/lindelof.md)
[P-space](../../families/branch-groups/values/p-space.md)
is therefore [$\omega$-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md).
The second player has [no winning strategy](../../families/branch-groups/values/menger.md)
in the Menger game.
