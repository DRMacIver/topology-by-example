---
name: Real-line charts give half-line charts
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.halfLineCharts_of_line
---
## Statement

Every [locally 1-Euclidean](../properties/locally-one-euclidean.md)
space is [locally a Euclidean half-line](../properties/locally-half-line.md).

## Proof

The exponential is a homeomorphism of $\mathbb R$ onto $(0,\infty)$,
which is open in $[0,\infty)$. Composing each real-line chart with the
exponential therefore gives a chart into the half-line. $\blacksquare$
