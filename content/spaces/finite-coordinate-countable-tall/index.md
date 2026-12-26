---
name: Finite-coordinate tree on a countable order of type greater than $\omega$
family: binary-chevron
hypothesis: [single, countable, long]
hypothesis_phrase: 'the tests prescribe single bits and $I$ has countable order type greater than $\omega$'
order: 4
witness: {I: 'WithTop ℕ', whole: 'false'}
witness_proofs: {single: rfl, long: TopologyByExample.BinaryChevron.withTop_infinite}
example: 'the natural numbers followed by a greatest element, with single-bit tests'
example_name: 'the finite-coordinate tree on $\omega+1$'
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: 'a finite-coordinate tree on a countable order of type greater than $\omega$'
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
single-bit tests over a countable well-order in which some element has
infinitely many predecessors. For example, take $I=\omega+1$.

## Description

There is a [countable network](../../families/binary-chevron/values/countable-network.md)
and each point has a [countable neighbourhood base](../../families/binary-chevron/values/first-countable.md).
Yet the topology has [no countable base](../../families/binary-chevron/values/not-second-countable.md).
A sequence of full branches can have
[two limits](../../families/binary-chevron/values/unique-sequential-limits.md).
