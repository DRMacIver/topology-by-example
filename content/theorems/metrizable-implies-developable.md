---
name: 'Metrizable spaces are developable'
kind: implication
hypotheses: [metrizable]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.metric
---
## Statement

Metrizable spaces are developable.

## Proof

For each $n\ge 1$ cover the space by all balls of radius $1/n$. The
star at $x$ lies in the ball of radius $2/n$ about $x$ by the triangle
inequality. $\blacksquare$
