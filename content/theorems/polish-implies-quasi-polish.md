---
name: Every Polish space is quasi-Polish
kind: implication
hypotheses: [polish]
conclusion: quasi-polish
status: lean
lean: TopologyByExample.QuasiPolishSpace.of_polish
---
## Statement

Every [Polish](../properties/polish.md) space is [quasi-Polish](../properties/quasi-polish.md).

## Proof

A separable metrizable space has a countable base, and a complete metric is [Smyth complete](completely-metrizable-implies-completely-quasi-metrizable.md). $\blacksquare$
