---
name: Scott sum with a nonempty finite set of marks
family: marked-scott-sums
hypothesis: [finite, nonempty]
hypothesis_phrase: '$A$ is finite and nonempty'
witness: {A: '({fun _ ↦ false} : Set (ℕ → Bool))'}
witness_proofs:
  finite: 'Set.finite_singleton _'
  nonempty: 'Set.singleton_nonempty _'
example: 'the singleton consisting of the constant zero branch'
example_name: 'the Scott sum with one mark'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.MarkedScottSums
forms:
  subject: a Scott sum with a nonempty finite set of marks
---
## Definition

In the [Scott sum with marked branches](../../families/marked-scott-sums/index.md)
let $A$ be finite and nonempty. For example, mark just the constant
zero branch. Then $Q_A$ has one point.

## Description

The sum is [disconnected](../../families/marked-scott-sums/values/not-connected.md)
and [σ-compact](../../families/marked-scott-sums/values/sigma-compact.md).
It [has a countable network](../../families/marked-scott-sums/values/countable-network.md).
