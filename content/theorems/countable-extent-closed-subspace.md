---
name: Closed subspaces preserve countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_isClosedEmbedding
concerns:
  properties: [countable-extent]
---
## Statement

Every closed subspace of a space with [countable extent](../properties/countable-extent.md) has countable extent.

## Proof

Let $Y$ be a closed subspace of a space $X$ with [countable extent](../properties/countable-extent.md), and let $D \subseteq Y$ be closed and discrete in $Y$. Because $Y$ is closed in $X$, $D$ is also closed in $X$, and its subspace topology from $X$ agrees with its subspace topology from $Y$, so $D$ is discrete in $X$. Since $X$ has countable extent, $D$ is countable. Thus $Y$ has countable extent. $\blacksquare$
