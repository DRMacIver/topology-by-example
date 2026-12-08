---
name: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces admit a group structure
kind: implication
hypotheses:
- locally-compact
- ~compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure
lean_proof: TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h2 h6
---
## Statement

Every [locally compact](../properties/locally-compact.md), non-[compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with no [isolated point](../properties/has-isolated-point.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Every such space partitions into a countably infinite discrete union of nonempty compact clopen subsets without isolated points, hence is homeomorphic to $\mathbb{Z} \times (\mathbb{Z}/2\mathbb{Z})^{\mathbb{N}}$, which is a topological group. $\blacksquare$
