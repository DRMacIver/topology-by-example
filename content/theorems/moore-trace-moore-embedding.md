---
name: 'Separable Moore extensions at weight at most $\aleph_1$'
kind: general
concerns:
  properties: [moore-space, separable]
status: lean
lean: TopologyByExample.MooreTraces.moore_extension
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Theorems 1.3 and 2.3, pp. 148–149, and 4.10, p. 155'
---
## Statement

Every [Moore space](../properties/moore-space.md) of weight
at most $\aleph_1$ embeds as a closed subspace of a
[separable](../properties/separable.md) Moore space.

## Proof

The empty space embeds in itself. In the nonempty case take
an [integer trace extension](moore-trace-simultaneous.md).
Its [isolated integers are dense](../families/moore-trace-extensions/values/separable.md),
the [embedding is closed](../families/moore-trace-extensions/results/embedding.md)
and [the extension is Moore](../families/moore-trace-extensions/values/moore-space.md). $\blacksquare$
