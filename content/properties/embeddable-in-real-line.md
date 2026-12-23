---
name: Embeddable in the real line
aliases: ["subspace of $\\mathbb{R}$"]
role: secondary
counted: false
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

This property describes the spaces that can be realised as subsets of the real line. They are exactly the [second countable generalised ordered spaces](../theorems/go-space-second-countable-implies-embeddable-in-real-line.md), so the property combines an order condition with a countability condition. Every such space has [covering dimension at most one](../theorems/embeddable-in-real-line-implies-dim-at-most-one.md), but the converse fails even for compact metrizable spaces: the [circle](../spaces/circle/index.md) does not embed in the line. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) shows that second countability is needed.
