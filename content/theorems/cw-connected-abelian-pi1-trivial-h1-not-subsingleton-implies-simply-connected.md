---
name: Connected CW-complexes with abelian fundamental group and trivial first homology are simply connected
kind: implication
hypotheses:
- cw-complex
- connected
- abelian-fundamental-group
- trivial-first-homology
- ~subsingleton
conclusion: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected
---
## Statement

Every non-subsingleton [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with an [abelian fundamental group](../properties/abelian-fundamental-group.md) and [trivial first homology](../properties/trivial-first-homology.md) is [simply connected](../properties/simply-connected.md).

## Proof

Every connected CW-complex is path-connected, and since it is not a subsingleton it is nonempty. By the Hurewicz theorem in degree $1$, $H_1(X; \mathbb{Z})$ is isomorphic to the abelianisation of $\pi_1(X, x_0)$. Because $\pi_1(X, x_0)$ is already abelian, it is isomorphic to $H_1(X; \mathbb{Z}) = 0$, so $X$ is simply connected. $\blacksquare$
