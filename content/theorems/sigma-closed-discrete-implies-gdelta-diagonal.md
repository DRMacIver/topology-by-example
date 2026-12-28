---
name: "σ-closed-discrete spaces have a $G_\\delta$-diagonal"
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.diagonal
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md)
space has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

The [square](product-sigma-closed-discrete.md) is σ-closed-discrete.
Thus [every subset of the square is $G_\delta$](sigma-closed-discrete-all-subsets-gdelta.md),
in particular the diagonal. $\blacksquare$
