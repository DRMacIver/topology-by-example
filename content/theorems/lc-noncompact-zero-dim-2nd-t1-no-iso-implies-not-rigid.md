---
name: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces are not rigid
kind: implication
hypotheses:
- locally-compact
- ~compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
conclusion: ~rigid
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_not_rigid
lean_proof: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_not_rigid h2 h6
---
## Statement

No [locally compact](../properties/locally-compact.md), non-[compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with no [isolated point](../properties/has-isolated-point.md) is [rigid](../properties/rigid.md).

## Proof

Every such space is homeomorphic to $\mathbb{N} \times \{0, 1\}^{\mathbb{N}}$, which admits nontrivial autohomeomorphisms such as coordinate flips on the Cantor factor. $\blacksquare$
