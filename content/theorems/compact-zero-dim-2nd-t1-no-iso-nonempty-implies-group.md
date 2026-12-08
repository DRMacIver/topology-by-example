---
name: Nonempty compact crowded zero-dimensional second-countable T1 spaces admit a group structure
kind: implication
hypotheses:
- compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
conditions:
- nonempty
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with no [isolated point](../properties/has-isolated-point.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Every such space is homeomorphic to the Cantor space $\{0, 1\}^{\mathbb{N}}$, which carries the compact product group structure of $(\mathbb{Z}/2\mathbb{Z})^{\mathbb{N}}$. $\blacksquare$
