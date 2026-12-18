---
name: Spaces with abelian fundamental group and finitely generated total homology have finitely generated fundamental group
kind: implication
hypotheses: [abelian-fundamental-group, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.HighLeverage.abelianFundamentalGroup_finitelyGeneratedHomology_implies_finitelyGeneratedFundamentalGroup
---
## Statement

Every space with [abelian fundamental group](../properties/abelian-fundamental-group.md) and [finitely generated total homology](../properties/finitely-generated-homology.md) has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $x \in X$ and let $C$ be the path component of $x$. Since every loop based at $x$ and every homotopy between loops lies in $C$, $\pi_1(C, x) \cong \pi_1(X, x)$. Because $\pi_1(X, x)$ is abelian, the degree-one Hurewicz theorem on $C$ yields an isomorphism $\pi_1(X, x) \cong H_1(C; \mathbb{Z})$.

Projecting singular chains onto the simplices lying in $C$ defines a chain retraction $C_*(X; \mathbb{Z}) \to C_*(C; \mathbb{Z})$ left-inverse to the inclusion, hence a surjective homomorphism $H_1(X; \mathbb{Z}) \twoheadrightarrow H_1(C; \mathbb{Z})$. Since $H_1(X; \mathbb{Z})$ is finitely generated, its quotient $H_1(C; \mathbb{Z}) \cong \pi_1(X, x)$ is also finitely generated. $\blacksquare$
