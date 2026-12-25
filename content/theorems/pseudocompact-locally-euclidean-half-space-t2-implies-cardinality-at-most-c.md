---
name: Pseudocompact Hausdorff locally Euclidean (possibly with boundary) spaces have cardinality at most continuum
kind: implication
hypotheses: [pseudocompact, locally-euclidean-half-space, t2]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.card_le_continuum_of_pseudocompact_of_locallyEuclideanHalf_of_t2
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md), [Hausdorff](../properties/t2.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Since $X$ is [locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), it is locally connected, so its connected components are open. If there were infinitely many components, pick an injective sequence $(C_n)_{n \in \mathbb{N}}$ of distinct components; the function $f : X \to \mathbb{R}$ equal to $n$ on $C_n$ and $0$ on all other components is continuous (every component is open) and unbounded, contradicting pseudocompactness. Thus $X$ has finitely many connected components, each of cardinality at most $\mathfrak{c}$ by [connected Hausdorff locally Euclidean spaces with boundary have cardinality at most continuum](connected-locally-euclidean-half-space-t2-implies-cardinality-at-most-c.md). $\blacksquare$
