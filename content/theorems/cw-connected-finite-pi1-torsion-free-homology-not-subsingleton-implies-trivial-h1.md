---
name: Connected CW-complexes with finite fundamental group and torsion-free homology have trivial first homology
kind: implication
hypotheses:
- cw-complex
- connected
- finite-fundamental-group
- torsion-free-homology
- ~subsingleton
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_finiteFundamentalGroup_torsionFreeHomology_not_subsingleton_trivialFirstHomology
---
## Statement

Every non-subsingleton [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with a [finite fundamental group](../properties/finite-fundamental-group.md) and [torsion-free homology](../properties/torsion-free-homology.md) has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

A non-subsingleton connected CW-complex is nonempty and path-connected. By the Hurewicz theorem in degree $1$, $H_1(X; \mathbb{Z})$ is isomorphic to the abelianisation of the finite group $\pi_1(X, x_0)$ and is therefore finite. A finite torsion-free abelian group is trivial, so $H_1(X; \mathbb{Z}) = 0$. $\blacksquare$
