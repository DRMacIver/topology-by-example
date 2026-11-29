---
name: Discrete spaces with countable extent are countable
kind: implication
hypotheses: [discrete, countable-extent]
conclusion: countable
axioms: []
status: lean
lean: TopologyByExample.countable_of_countableExtent
---
## Statement

A discrete space with [countable extent](../properties/countable-extent.md) is
countable.

## Proof

Let $X$ be discrete with countable extent, so that every closed discrete subset
of $X$ is countable. Every subset of $X$ is open, so every subset is also
closed, and $X$ is a discrete subspace of itself. Thus $X$ is a closed discrete
subset of $X$, and hence countable. $\blacksquare$
