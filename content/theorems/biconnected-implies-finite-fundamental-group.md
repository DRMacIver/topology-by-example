---
name: Biconnected spaces have finite fundamental groups
kind: implication
hypotheses: [biconnected]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.BiconnectedSpace.finiteFundamentalGroup
---
## Statement

Every [biconnected](../properties/biconnected.md) space has
[finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

At each basepoint $x$ the
[positive homotopy groups vanish](biconnected-positive-homotopy-groups.md).
In degree one this says that $\pi_1(X,x)$ is trivial, hence finite. $\blacksquare$
