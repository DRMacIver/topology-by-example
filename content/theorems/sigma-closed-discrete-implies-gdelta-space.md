---
name: "σ-closed-discrete spaces are $G_\\delta$ spaces"
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.gDeltaSpace
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md) space
is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

[Every subset is $G_\delta$](sigma-closed-discrete-all-subsets-gdelta.md),
including every closed subset. $\blacksquare$
