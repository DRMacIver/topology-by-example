---
name: The uniform box power with all branch tests
family: branch-box-powers
hypothesis: [nonempty, infinite, closed, uncountable, cantor, all]
hypothesis_phrase: '$A$ is the whole of Baire space'
witness:
  A: '(Set.univ : Set TopologyByExample.BranchBox.Branch)'
witness_proofs:
  nonempty: 'TopologyByExample.BranchBox.all_rich.nonempty'
  infinite: 'TopologyByExample.BranchBox.all_rich.infinite'
  closed: 'isClosed_univ'
  uncountable: 'TopologyByExample.BranchBox.uncountable'
  cantor: 'TopologyByExample.BranchBox.all_rich'
  all: 'rfl'
example: 'the uniform box power with all branch tests'
example_name: 'The uniform box power with all branch tests'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.BranchBoxProfiles
forms:
  subject: 'the uniform box power with all branch tests'
---
## Definition

Use every element of [Baire space](../baire-space/index.md) as
a [branch test](../../families/branch-box-powers/index.md).

## Description

This is a [nonnormal](../../families/branch-box-powers/values/normal.md)
uniform box power of a countable discrete alphabet on which the
[first player wins the proximal game](../../families/branch-box-powers/results/proximal.md).
The choice of uniformity matters. With the discrete uniformity
the diagonal itself is an entourage, so a single entourage fixes
all letters simultaneously and the resulting power is discrete.
