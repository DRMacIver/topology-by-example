---
name: First-countable T₀ spaces admitting a topological group structure are metrizable
kind: implication
hypotheses: [first-countable, t0, admits-topological-group-structure]
conclusion: metrizable
status: lean
lean: TopologyByExample.firstCountable_t0_admitsGroup_metrizable
---
## Statement

Every [first countable](../properties/first-countable.md) [T₀](../properties/t0.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [metrizable](../properties/metrizable.md).

## Proof

Equip $X$ with a compatible topological group structure and its induced right uniformity. Because $X$ is first countable, the neighbourhood filter of the identity has a countable base, so the uniformity has a countable base of entourages. Every uniform space with a countably generated uniformity is pseudometrizable, and since $X$ is T₀ it is metrizable. $\blacksquare$
