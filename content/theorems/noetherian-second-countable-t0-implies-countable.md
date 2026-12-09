---
name: Second countable Noetherian T₀ spaces are countable
kind: implication
hypotheses: [t0, noetherian, second-countable]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_noetherian_of_secondCountable_of_t0
---
## Statement

Every [T₀](../properties/t0.md) [Noetherian](../properties/noetherian.md) [second countable](../properties/second-countable.md) space is [countable](../properties/countable.md).

## Proof

Let $X$ be T₀, Noetherian, and second countable, with countable base $\mathcal{B}$. Every open subset of $X$ is compact and hence a finite union of members of $\mathcal{B}$, so $X$ has only countably many open subsets. Because $X$ is T₀, the map $x \mapsto X \setminus \overline{\{x\}}$ injects $X$ into the set of open subsets of $X$, so $X$ is countable. $\blacksquare$
