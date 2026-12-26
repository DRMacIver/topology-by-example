---
name: Chevron tree on a countable order of type greater than $\omega$
family: binary-chevron
hypothesis: [chevron, countable, long]
hypothesis_phrase: 'the tests prescribe prefixes and $I$ has countable order type greater than $\omega$'
order: 2
witness: {I: 'WithTop ℕ', whole: 'true'}
witness_proofs: {chevron: rfl, long: TopologyByExample.BinaryChevron.withTop_infinite}
example: 'the natural numbers followed by a greatest element, with prefix tests'
example_name: 'the chevron tree on $\omega+1$'
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: 'a chevron tree on a countable order of type greater than $\omega$'
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
prefix tests over a countable well-order in which some element has infinitely
many predecessors. For example, take $I=\omega+1$.

## Description

The space is [first countable](../../families/binary-chevron/values/first-countable.md).
A test prescribing an infinite prefix gives
[uncountably many disjoint open sets](../../families/binary-chevron/values/not-ccc.md)
as the prefix varies. For $I=\omega+1$ every full branch is
[isolated](../../families/binary-chevron/results/isolated.md).
