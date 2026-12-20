---
name: Pointed contractions in spaces of at most one point
kind: implication
hypotheses: [subsingleton]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.PointedContractions.of_subsingleton
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) admits
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

For any point $x$ the identity is the constant map at $x$, so the
stationary homotopy suffices. If the space is empty there is no point
to consider. $\blacksquare$
