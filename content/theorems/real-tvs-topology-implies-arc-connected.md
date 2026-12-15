---
name: Spaces with a real TVS topology are arc connected
kind: implication
hypotheses: [real-tvs-topology]
conclusion: arc-connected
status: lean
lean: TopologyByExample.injectivelyPathConnected_of_vector
---
## Statement

Spaces with a real TVS topology are arc connected.

## Proof

For $x\ne y$, the continuous map $t\mapsto x+t(y-x)$ on $[0,1]$ joins $x$ to $y$.
It is injective since $y-x$ is nonzero. $\blacksquare$
