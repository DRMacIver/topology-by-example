---
name: 'Initial chains with lists on $\aleph_1$ letters'
family: branch-groups
hypothesis: [first, listed]
hypothesis_phrase: '$|I|=\aleph_1$ and $B$ admits lists'
witness:
  I: TopologyByExample.OmegaOne
  B: '(TopologyByExample.ThinBranch.eventual TopologyByExample.OmegaOne)'
witness_proofs:
  first: TopologyByExample.RankedP.omega_card
  listed: 'TopologyByExample.ThinBranch.eventual_listed TopologyByExample.OmegaOne'
example: 'the eventually constant sequences of countable ordinals'
example_name: 'the group from eventually constant sequences in $\omega_1$'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.ThinBranchExamples
forms:
  subject: 'a group of initial chains with lists on $\aleph_1$ letters'
---
## Definition

Take a [group of initial chains](../../families/branch-groups/index.md)
with $|I|=\aleph_1$ and $B$ admitting lists. For example, take the
[eventually constant branches](../../families/branch-groups/results/eventual.md)
on $\omega_1$.

## Description

The group is [monotonically normal](../../families/branch-groups/values/monotone.md).
The second player can [win with one choice](../../families/branch-groups/results/one-choice.md)
in the Rothberger game, but [cannot win](../../families/branch-groups/values/two.md)
the Menger game using only the inning and the last two covers.
