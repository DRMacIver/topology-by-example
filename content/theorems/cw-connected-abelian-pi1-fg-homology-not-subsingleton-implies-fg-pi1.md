---
name: Connected CW-complexes with abelian fundamental group and finitely generated homology have finitely generated fundamental group
kind: implication
hypotheses:
- cw-complex
- connected
- abelian-fundamental-group
- finitely-generated-homology
- ~subsingleton
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_abPi1_fgH_not_subsingleton_fgPi1
---
## Statement

Every non-subsingleton [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with an [abelian fundamental group](../properties/abelian-fundamental-group.md) and [finitely generated total homology](../properties/finitely-generated-homology.md) has a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

A non-subsingleton connected CW-complex is nonempty and path-connected. By the Hurewicz theorem in degree $1$, its abelian fundamental group $\pi_1(X, x_0)$ is isomorphic to $H_1(X; \mathbb{Z})$, which is finitely generated. $\blacksquare$
