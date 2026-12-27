---
name: Baire space as an image of a Bernstein set
kind: general
concerns: {properties: [projectively-menger, compact, countable]}
status: lean
lean: TopologyByExample.RealBernstein.Hits.surjection
---
## Statement

Let $S\subseteq\mathbb R$ meet every uncountable closed set,
and suppose $\mathbb R\setminus S$ is dense. Then $S$ maps
continuously onto [Baire space](../spaces/baire-space/index.md).

## Proof

The set $S$ is [dense](bernstein-dense.md). Enlarge $S$ to a
subspace of the line [homeomorphic to Baire space squared](real-dense-codense-baire-square.md).
Each fibre of the first projection contains a copy of the Cantor set,
obtained by taking binary sequences in the second factor. This is
an uncountable compact subset of the line and hence closed. Each
fibre must therefore meet $S$, so the first projection restricted
to $S$ is surjective. $\blacksquare$
