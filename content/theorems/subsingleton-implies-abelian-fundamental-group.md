---
name: Subsingleton spaces have abelian fundamental group
kind: implication
hypotheses:
- subsingleton
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_abelianFundamentalGroup
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

Every loop in a space with at most one point is unique, so $\pi_1(X, x)$ is trivial and hence abelian at every basepoint. $\blacksquare$
