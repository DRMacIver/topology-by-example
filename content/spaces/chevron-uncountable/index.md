---
name: Chevron tree on an uncountable order
family: binary-chevron
hypothesis: [chevron, uncountable]
hypothesis_phrase: 'the tests prescribe prefixes and $I$ is uncountable'
order: 3
witness: {I: 'TopologyByExample.BinaryChevron.Index', whole: 'true'}
witness_proofs:
  chevron: rfl
  uncountable: 'TopologyByExample.BinaryChevron.uncountable_of_large TopologyByExample.BinaryChevron.mk_index.ge'
example: 'the initial ordinal of $\mathfrak c$ with prefix tests'
example_name: 'the chevron tree on the initial ordinal of $\mathfrak c$'
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: a chevron tree on an uncountable order
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
prefix tests on an uncountable well-order $I$. For example, take the
least ordinal of cardinality $\mathfrak c$.

## Description

Well-ordered nets suffice to reach every
[closure point](../../families/binary-chevron/values/radial.md).
At a node of length $\omega_1$ the shorter prefixes show that
[countable tightness fails](../../families/binary-chevron/values/countable-tightness.md).
