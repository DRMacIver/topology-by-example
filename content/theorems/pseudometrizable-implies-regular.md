---
name: Pseudometrizable spaces are regular
kind: implication
hypotheses: [pseudometrizable]
conclusion: regular
status: lean
lean: instance
---
## Statement

Pseudometrizable spaces are regular.

## Proof

Inside each open ball of positive radius about $x$, the closed ball
about $x$ of half that radius is a closed neighbourhood of $x$.
It is closed because distance to $x$ is continuous by the triangle inequality. $\blacksquare$
