---
name: Biconnected spaces have abelian fundamental groups
kind: implication
hypotheses: [biconnected]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.BiconnectedSpace.abelianFundamentalGroup
---
## Statement

Every [biconnected](../properties/biconnected.md) space has
[abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

At each basepoint $x$ the
[positive homotopy groups vanish](biconnected-positive-homotopy-groups.md).
In degree one this says that $\pi_1(X,x)$ is trivial, hence abelian. $\blacksquare$
