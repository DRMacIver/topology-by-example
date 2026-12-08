---
name: Nonempty compact crowded zero-dimensional second-countable T1 spaces are countable dense homogeneous
kind: implication
hypotheses:
- compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
conditions:
- nonempty
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
---
## Statement

Every nonempty [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with no [isolated point](../properties/has-isolated-point.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Every such space is homeomorphic to the Cantor space $\{0, 1\}^{\mathbb{N}}$, on which any two countable dense subsets are matched by a back-and-forth construction of clopen partition bijections. $\blacksquare$
