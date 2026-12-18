---
name: Spaces with finite fundamental group and torsion-free homology have trivial first homology
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-homology]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.HighLeverage.finiteFundamentalGroup_torsionFreeHomology_implies_trivialFirstHomology
---
## Statement

Every space with [finite fundamental group](../properties/finite-fundamental-group.md) and [torsion-free homology](../properties/torsion-free-homology.md) has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Let $\alpha \in H_1(X; \mathbb{Z})$ be represented by a singular $1$-cycle $z$. Since $z$ is a finite linear combination of singular $1$-simplices and every simplex together with its faces lies in a single path component, decomposing $z$ by path components expresses $\alpha$ as a finite sum $\alpha = \sum_{j=1}^m (i_j)_*(\alpha_j)$, where each $C_j$ is the path component of a point $x_j \in X$, $i_j : C_j \hookrightarrow X$ is the inclusion, and $\alpha_j \in H_1(C_j; \mathbb{Z})$.

For each $j$, the degree-one Hurewicz theorem identifies $H_1(C_j; \mathbb{Z})$ with the abelianisation of $\pi_1(C_j, x_j) \cong \pi_1(X, x_j)$. Since $\pi_1(X, x_j)$ is finite, $H_1(C_j; \mathbb{Z})$ is finite, so $\alpha_j$ has finite additive order. Its image $(i_j)_*(\alpha_j)$ therefore has finite order in $H_1(X; \mathbb{Z})$, which is torsion-free, giving $(i_j)_*(\alpha_j) = 0$. Summing over $j$ yields $\alpha = 0$. $\blacksquare$
