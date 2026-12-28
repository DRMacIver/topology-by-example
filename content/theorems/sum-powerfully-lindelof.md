---
name: Powerful Lindelöfness and a compact summand
kind: transfer
operator: sum
clauses:
  - [~result.powerfully-lindelof, arg1.powerfully-lindelof]
  - [~arg1.powerfully-lindelof, ~arg2.compact, result.powerfully-lindelof]
exchange: true
lean_proof: >-
  ⟨TopologyByExample.PowerfullyLindelof.of_sum,
  fun h _ ↦ TopologyByExample.PowerfullyLindelof.sum_compact h⟩
status: lean
lean: TopologyByExample.PowerfullyLindelof.sum_compact
---
## Statement

If the [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[powerfully Lindelöf](../properties/powerfully-lindelof.md), so is each
summand. If one summand is [compact](../properties/compact.md), it suffices
for the other to be powerfully Lindelöf.

## Proof

The countable power of each summand is closed in the countable power
of the sum, so inherits the Lindelöf property.

Conversely suppose $X$ is powerfully Lindelöf and $Y$ is compact.
If both are nonempty, $X\times Y$ is
[powerfully Lindelöf](product-powerfully-lindelof-compact.md), so
[the sum is too](powerfully-lindelof-product-iff-sum.md).
If either is empty the sum is homeomorphic to the other summand,
and compact spaces have compact countable powers. $\blacksquare$
