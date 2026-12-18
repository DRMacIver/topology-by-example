---
name: Discrete spaces are ultraparacompact
kind: implication
hypotheses: [discrete]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.SmallPropertySets.ultraparacompactSpace_of_discreteTopology
---
## Statement

Every [discrete](../properties/discrete.md) space is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

For any open cover of a discrete space, the family of all singletons $\{x\}$ is a pairwise disjoint open (hence clopen) cover refining it. $\blacksquare$
