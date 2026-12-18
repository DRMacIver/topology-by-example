---
name: "Recognising subspaces of Euclidean spaces"
kind: implication
hypotheses: [finite-dimensional, second-countable, metrizable]
conclusion: embeddable-in-euclidean-space
status: lean
lean: TopologyByExample.EuclideanRecognition.euclidean
references:
- {source: engelking-dimension-1978, locator: "Theorem 1.11.4, p. 120"}
---
## Statement

Every [second countable](../properties/second-countable.md)
[metrizable](../properties/metrizable.md) space of
[finite covering dimension](../properties/finite-dimensional.md)
[embeds in a Euclidean space](../properties/embeddable-in-euclidean-space.md).

## Proof

Choose a finite upper bound $n$ for the covering dimension. The
[Menger–Nöbeling theorem](menger-nobeling-embedding.md) gives an embedding
in $\mathbb R^{2n+1}$. $\blacksquare$
