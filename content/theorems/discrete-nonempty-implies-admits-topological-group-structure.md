---
name: Every nonempty discrete space admits a topological group structure
kind: implication
hypotheses: [discrete]
conditions: [nonempty]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [discrete](../properties/discrete.md) space [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Let $X$ be a nonempty discrete space. If $X$ is finite of cardinality $n \ge 1$, transport the additive group structure of $\mathbb{Z}/n\mathbb{Z}$ along a bijection with $X$. If $X$ is infinite, the direct sum $\bigoplus_{x \in X} \mathbb{Z}/2\mathbb{Z}$ has the same cardinality as $X$, so transport its group structure to $X$. Because every map out of a discrete space is continuous, multiplication and inversion are continuous for the discrete topology on $X$. $\blacksquare$
