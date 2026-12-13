---
name: Discrete spaces of cardinality at most $\mathfrak c$ have a separable metrizable compression
kind: implication
hypotheses: [discrete, cardinality-at-most-c]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.discrete
---
## Statement

Discrete spaces of cardinality at most $\mathfrak c$ have a separable metrizable compression.

## Proof

Choose an injection into the real line. Pull back the topology of its image,
which is metrizable and second countable. The discrete topology contains
this topology. $\blacksquare$
