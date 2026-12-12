---
name: CW-complexes of countable extent are separable
kind: implication
hypotheses: [cw-complex, countable-extent]
conclusion: separable
status: lean
lean: TopologyByExample.CWComplexes.cw_countableExtent_separable
---
## Statement

Every [CW-complex](../properties/cw-complex.md) of [countable extent](../properties/countable-extent.md) is [separable](../properties/separable.md).

## Proof

Choose one point in every open cell. Each subset of the chosen
points has finite intersection with every closed cell, by
closure-finiteness, and is therefore closed in the complex.
The chosen set is closed and discrete, hence countable. Thus there
are only countably many cells. Each closed cell is separable as
a continuous image of a closed Euclidean ball, so the union of
countable dense subsets of the closed cells is countable and dense. $\blacksquare$
