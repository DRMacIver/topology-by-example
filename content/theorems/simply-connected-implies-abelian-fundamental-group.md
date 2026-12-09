---
name: Simply connected spaces have abelian fundamental group
kind: implication
hypotheses:
- simply-connected
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

At every basepoint $x$, every loop based at $x$ is homotopic relative to its endpoints to the constant loop, so $\pi_1(X, x)$ is trivial and hence abelian. $\blacksquare$
