---
name: 'All initial chains on $\aleph_1$ letters'
family: branch-groups
hypothesis: [first, full]
hypothesis_phrase: '$|I|=\aleph_1$ and $B=I^{\mathbb N}$'
witness:
  I: TopologyByExample.OmegaOne
  B: '(Set.univ : Set (ℕ → TopologyByExample.OmegaOne))'
witness_proofs:
  first: TopologyByExample.RankedP.omega_card
  full: rfl
example: 'all sequences of countable ordinals'
example_name: 'the group from all sequences in $\omega_1$'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.ThinBranchExamples
forms:
  subject: 'the group of all initial chains on $\aleph_1$ letters'
---
## Definition

Take a [group of initial chains](../../families/branch-groups/index.md)
with $|I|=\aleph_1$ and every infinite branch allowed. For example,
take all sequences of countable ordinals.

## Description

Already two letters support a
[closed discrete set](../../families/branch-groups/values/full-closed.md)
of size continuum, so $B$ is not thin and the group is
[not even weakly Lindelöf](../../families/branch-groups/values/not-weak.md).
It remains [monotonically normal](../../families/branch-groups/values/monotone.md).
