---
name: "The Menger–Nöbeling embedding theorem"
kind: general
concerns: {properties: [second-countable, metrizable, finite-dimensional, embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.EuclideanRecognition.mengerNobeling
references:
- {source: engelking-dimension-1978, locator: "Theorem 1.11.4, p. 120"}
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md)
[metrizable](../properties/metrizable.md) space with covering dimension
at most $n$. Then $X$ embeds in $\mathbb R^{2n+1}$.

## Proof

By [approximation in general position](menger-nobeling-approximation.md),
the bounded embeddings are dense among bounded continuous maps to $\mathbb R^{2n+1}$
with the uniform metric. This function space contains the zero map, so
the set of embeddings is nonempty. $\blacksquare$
