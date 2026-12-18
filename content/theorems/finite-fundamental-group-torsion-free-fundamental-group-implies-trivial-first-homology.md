---
name: Spaces with finite torsion-free fundamental group have trivial first homology
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-fundamental-group]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.HighLeverage.finiteFundamentalGroup_torsionFreeFundamentalGroup_implies_trivialFirstHomology
---
## Statement

Every space with [finite](../properties/finite-fundamental-group.md) [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md) has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Every element of a finite group has finite order, so a finite torsion-free group is trivial. Thus $\pi_1(X, x)$ is trivial for every $x \in X$. For any path component $C$ of $X$ with basepoint $x \in C$, the degree-one Hurewicz theorem identifies $H_1(C; \mathbb{Z})$ with the abelianisation of $\pi_1(C, x) \cong \pi_1(X, x) = 0$, so $H_1(C; \mathbb{Z}) = 0$.

Every singular $1$-cycle in $X$ is a finite linear combination of singular $1$-simplices, each lying in a single path component together with its faces, so every class in $H_1(X; \mathbb{Z})$ is a finite sum of images from individual path components $H_1(C_j; \mathbb{Z}) = 0$. Hence $H_1(X; \mathbb{Z}) = 0$. $\blacksquare$
