---
name: A weakly Lindelöf space with a σ-locally finite base is second countable
kind: implication
hypotheses: [weakly-lindelof, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.second_countable
cross_ids:
  pi-base: [T000062]
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Discard the empty set from the base and write what remains as a countable
union of locally finite families. Each of these families is
[countable](weakly-lindelof-locally-finite-countable.md), so the base is
countable. $\blacksquare$
