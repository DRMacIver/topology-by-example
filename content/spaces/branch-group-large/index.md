---
name: 'Initial chains with lists on $2^{\mathfrak c}$ letters'
family: branch-groups
hypothesis: [large, listed]
hypothesis_phrase: '$|I|=2^{\mathfrak c}$ and $B$ admits lists'
witness:
  I: TopologyByExample.ThinBranch.Large
  B: '(TopologyByExample.ThinBranch.eventual TopologyByExample.ThinBranch.Large)'
witness_proofs:
  large: TopologyByExample.ThinBranch.size_large
  listed: 'TopologyByExample.ThinBranch.eventual_listed TopologyByExample.ThinBranch.Large'
example: 'the eventually constant sequences of subsets of the real line'
example_name: 'the group from eventually constant sequences in $\mathcal P(\mathbb R)$'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.ThinBranchExamples
forms:
  subject: 'a group of initial chains with lists on $2^{\mathfrak c}$ letters'
---
## Definition

Take a [group of initial chains](../../families/branch-groups/index.md)
with $|I|=2^{\mathfrak c}$ and $B$ admitting lists. For example, take
the [eventually constant branches](../../families/branch-groups/results/eventual.md)
on $\mathcal P(\mathbb R)$.

## Description

This group is [strategically Rothberger](../../families/branch-groups/values/rothberger.md).
Its [density exceeds the continuum](../../families/branch-groups/values/large-density.md)
and it [fails complete normality](../../families/branch-groups/values/complete-normality.md).
