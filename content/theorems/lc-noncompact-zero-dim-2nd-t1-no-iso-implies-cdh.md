---
name: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces are CDH
kind: implication
hypotheses:
- locally-compact
- ~compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
lean_proof: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h2 h6
---
## Statement

Every [locally compact](../properties/locally-compact.md), non-[compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with no [isolated point](../properties/has-isolated-point.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Every such space is homeomorphic to $\mathbb{N} \times \{0, 1\}^{\mathbb{N}}$, which is a discrete union of copies of the Cantor space and therefore countable dense homogeneous. $\blacksquare$
