---
name: Biconnected spaces are aspherical
kind: implication
hypotheses: [biconnected]
conclusion: aspherical
status: lean
lean: TopologyByExample.BiconnectedSpace.aspherical
---
## Statement

Every [biconnected](../properties/biconnected.md) space is
[aspherical](../properties/aspherical.md).

## Proof

At each basepoint $x$ the [positive homotopy groups vanish](biconnected-positive-homotopy-groups.md).
In particular $\pi_n(X,x)$ is trivial for every $n\ge 2$. $\blacksquare$
