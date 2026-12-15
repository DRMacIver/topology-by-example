---
name: Sequentially discrete spaces whose closed sets are G-delta are anticompact
kind: implication
hypotheses: [sequentially-discrete, gdelta-space]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md) space in which [every closed set is a $G_\delta$](../properties/gdelta-space.md) is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be a compact subspace. Every closed subset of $K$ is the trace of a closed, hence $G_\delta$, subset of the whole space, so it is a $G_\delta$ in $K$. Hence every open subset of $K$ is a countable union of closed, hence compact, subsets of $K$, and so is Lindelöf; that is, $K$ is hereditarily Lindelöf. It is also sequentially discrete, so it is finite by [the hereditarily Lindelöf case](sequentially-discrete-hereditarily-lindelof-implies-anticompact.md). $\blacksquare$
