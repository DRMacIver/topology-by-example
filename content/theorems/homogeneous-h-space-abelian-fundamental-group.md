---
name: Homogeneous H-spaces have abelian fundamental groups
kind: implication
hypotheses: [homogeneous, h-space]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.homogeneous_admitsHSpaceStructure_abelianFundamentalGroup
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[H-space](../properties/h-space.md) has an
[abelian fundamental group](../properties/abelian-fundamental-group.md)
at every basepoint.

## Proof

Choose a point $e$ with [abelian fundamental group](h-space-abelian-unit.md).
Given any $x$, take a homeomorphism carrying $x$ to $e$. Its induced
isomorphism $\pi_1(X,x)\cong\pi_1(X,e)$ gives commutativity at $x$. $\blacksquare$
