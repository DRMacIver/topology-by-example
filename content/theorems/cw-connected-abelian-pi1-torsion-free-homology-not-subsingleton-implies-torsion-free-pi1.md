---
name: Connected CW-complexes with abelian fundamental group and torsion-free homology have torsion-free fundamental group
kind: implication
hypotheses:
- cw-complex
- connected
- abelian-fundamental-group
- torsion-free-homology
- ~subsingleton
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_abPi1_tfH_not_subsingleton_tfPi1
---
## Statement

Every non-subsingleton [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with an [abelian fundamental group](../properties/abelian-fundamental-group.md) and [torsion-free homology](../properties/torsion-free-homology.md) has a [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

A non-subsingleton connected CW-complex is nonempty and path-connected. By the Hurewicz theorem in degree $1$, its abelian fundamental group $\pi_1(X, x_0)$ is isomorphic to $H_1(X; \mathbb{Z})$, which is torsion-free. $\blacksquare$
