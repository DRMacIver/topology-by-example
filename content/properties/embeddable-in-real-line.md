---
name: Embeddable in the real line
aliases: ["subspace of $\\mathbb{R}$"]
role: secondary
cross_ids:
  pi-base: P000097
lean: TopologyByExample.EmbeddableInRealLine X
lean_invariant: TopologyByExample.Homeomorph.embeddableInRealLine_iff
forms:
  adjective: embeddable in the real line
  predicate: is embeddable in the real line
  negation: is not embeddable in the real line
  plural: are embeddable in the real line
  plural_negation: are not embeddable in the real line
---
## Definition

A space $X$ is **embeddable in the real line** if there exists a topological
embedding $f : X \to \mathbb{R}$, that is, a map giving a homeomorphism from
$X$ onto its image $f(X)$ with the subspace topology inherited from
$\mathbb{R}$.

## Motivation

Spaces embeddable in the real line are the one-dimensional geometric prototype inside [spaces embeddable in Euclidean space](embeddable-in-euclidean-space.md). Every such space is [second-countable](second-countable.md), [metrizable](metrizable.md), and of covering dimension at most one, though not every one-dimensional separable metrizable space—such as the circle $S^1$—embeds in $\mathbb{R}$. Understanding which spaces embed in $\mathbb{R}$ links orderability, connectedness, and classical real analysis.
