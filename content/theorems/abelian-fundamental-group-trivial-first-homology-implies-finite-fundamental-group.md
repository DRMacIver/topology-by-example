---
name: Spaces with abelian fundamental group and trivial first homology have finite fundamental group
kind: implication
hypotheses: [abelian-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.HighLeverage.abelianFundamentalGroup_trivialFirstHomology_implies_finiteFundamentalGroup
---
## Statement

Every space with [abelian fundamental group](../properties/abelian-fundamental-group.md) and [trivial first homology](../properties/trivial-first-homology.md) has [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

Fix $x \in X$ and let $C$ be the path component of $x$. Projecting singular chains onto the simplices landing in $C$ gives a chain retraction $C_*(X; \mathbb{Z}) \to C_*(C; \mathbb{Z})$ left-inverse to inclusion, so $H_1(C; \mathbb{Z})$ embeds into $H_1(X; \mathbb{Z}) = 0$ and is therefore trivial. Since $\pi_1(X, x) \cong \pi_1(C, x)$ is abelian, the degree-one Hurewicz theorem gives $\pi_1(X, x) \cong H_1(C; \mathbb{Z}) = 0$, which is finite. $\blacksquare$
