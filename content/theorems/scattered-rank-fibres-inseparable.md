---
name: No two real label fibres admit a clopen separator
kind: general
concerns:
  properties: [scattered, strongly-zero-dimensional]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.no_clopen_between_fibres
---
## Statement

Let $h:X\to\mathbb R$ be the real label in the
[scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before collapse. For any real $s,t$, no clopen set contains the
fibre over $s$ and misses the fibre over $t$.

## Proof

For a proposed clopen separator take a
[section](scattered-rank-clopen-section.md) of $h$ with image
wholly inside it or wholly outside it. The image meets both
fibres, a contradiction. $\blacksquare$
