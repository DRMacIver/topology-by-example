---
name: 'Separable Moore extensions at weight at most the continuum under CH'
kind: general
concerns:
  properties: [moore-space, weight-at-most-c, separable]
axioms: [ch]
status: lean
lean: TopologyByExample.MooreTraces.ch_embedding
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Theorems 1.3 and 2.3, pp. 148–149'
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Contributed Problems B1, p. 3, and Rudin’s Lecture Notes E4, p. 112'
    note: 'B1 records the implication from CH. E4 lists three extra conditions that this implication does not require.'
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [Moore space](../properties/moore-space.md) of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
embeds as a closed subspace of a
[separable](../properties/separable.md) Moore space.

## Proof

The bound on weight becomes $\aleph_1$.
Apply the [separable Moore extension theorem](moore-trace-moore-embedding.md). $\blacksquare$
