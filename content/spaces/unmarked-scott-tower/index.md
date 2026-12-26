---
name: Scott tower of unmarked supports
family: marked-scott-sums
hypothesis: [empty]
witness: {A: '(∅ : Set (ℕ → Bool))'}
witness_proofs: {empty: rfl}
example: 'the empty set of marks'
example_name: 'the unmarked tower'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.MarkedScottSums
forms:
  subject: the Scott tower of unmarked supports
---
## Definition

Take $A=\varnothing$ in the [Scott sum with marked branches](../../families/marked-scott-sums/index.md).
Every support is allowed, and there is no second summand.

## Description

The tower is [ultraconnected](../../families/marked-scott-sums/values/ultraconnected.md)
and [σ-compact](../../families/marked-scott-sums/values/sigma-compact.md)
but [not compact](../../families/marked-scott-sums/values/not-compact.md).
As a [Scott space](../../families/marked-scott-sums/values/scott.md)
it is [hemicompact](../../theorems/scott-sigma-compact-implies-hemicompact.md)
and hence [Markov $k$-Rothberger](../../theorems/hemicompact-implies-markov-k-rothberger.md).
