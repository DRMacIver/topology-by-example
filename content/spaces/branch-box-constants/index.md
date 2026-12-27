---
name: The uniform box power with constant branch tests
family: branch-box-powers
hypothesis: [nonempty, infinite, closed, countable, constants]
hypothesis_phrase: '$A$ consists of all constant branches'
witness:
  A: 'TopologyByExample.BranchBox.constants'
witness_proofs:
  nonempty: 'TopologyByExample.BranchBox.constants_nonempty'
  infinite: 'TopologyByExample.BranchBox.constants_infinite'
  closed: 'TopologyByExample.BranchBox.constants_closed'
  countable: 'TopologyByExample.BranchBox.constants_countable'
  constants: 'rfl'
example: 'the uniform box power with constant branch tests'
example_name: 'The uniform box power with constant branch tests'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.BranchBoxProfiles
forms:
  subject: 'the uniform box power with constant branch tests'
---
## Definition

Use the [uniform power with branch tests](../../families/branch-box-powers/index.md)
in which the tests are the constant branches, one for each natural
number.

## Description

The power admits both a
[complete metric](../../families/branch-box-powers/values/completely-metrizable.md)
and an [ultrametric](../../families/branch-box-powers/values/ultrametrizable.md).
It contains [continuum many isolated points](../../families/branch-box-powers/values/closed-discrete-continuum.md)
and a [closed copy of Baire space](../../families/branch-box-powers/results/baire.md).
