---
name: Biconnected spaces have torsion-free fundamental groups
kind: implication
hypotheses: [biconnected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.BiconnectedSpace.torsionFreeFundamentalGroup
---
## Statement

Every [biconnected](../properties/biconnected.md) space has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

At each basepoint $x$ the
[positive homotopy groups vanish](biconnected-positive-homotopy-groups.md).
In degree one this says that $\pi_1(X,x)$ is trivial, hence torsion-free. $\blacksquare$
