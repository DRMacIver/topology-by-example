---
name: Scott sum with every branch marked
family: marked-scott-sums
hypothesis: [full]
witness: {A: '(Set.univ : Set (ℕ → Bool))'}
witness_proofs: {full: rfl}
example: 'the full Cantor space'
example_name: 'the fully marked Scott sum'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.MarkedScottSums
forms:
  subject: the fully marked Scott sum
---
## Definition

Take $A=C$ in the [Scott sum with marked branches](../../families/marked-scott-sums/index.md).
The second summand is the Smyth powerdomain of Cantor space.

## Description

The allowed supports are finite, and the first summand prevents
[Lindelöfness](../../families/marked-scott-sums/values/not-lindelof.md).
The sum also fails the
[countable chain condition](../../families/marked-scott-sums/values/not-ccc.md).
