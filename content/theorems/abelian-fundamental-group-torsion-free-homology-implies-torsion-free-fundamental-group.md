---
name: Spaces with abelian fundamental group and torsion-free homology have torsion-free fundamental group
kind: implication
hypotheses: [abelian-fundamental-group, torsion-free-homology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.HighLeverage.abelianFundamentalGroup_torsionFreeHomology_implies_torsionFreeFundamentalGroup
---
## Statement

Every space with [abelian fundamental group](../properties/abelian-fundamental-group.md) and [torsion-free homology](../properties/torsion-free-homology.md) has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x \in X$ and let $C$ be the path component of $x$. Every continuous loop in $X$ based at $x$, and every homotopy between such loops, has image inside $C$, so $\pi_1(C, x) \cong \pi_1(X, x)$. Since $\pi_1(X, x)$ is abelian, the degree-one Hurewicz isomorphism on the path-connected space $C$ identifies $\pi_1(X, x)$ with $H_1(C; \mathbb{Z})$.

Each singular simplex in $X$ is path-connected and therefore lands in a single path component together with all of its faces. Sending every singular simplex with image in $C$ to itself and every other singular simplex to $0$ defines a chain retraction $C_*(X; \mathbb{Z}) \to C_*(C; \mathbb{Z})$ left-inverse to the inclusion $C_*(C; \mathbb{Z}) \to C_*(X; \mathbb{Z})$. Passing to homology yields an injective homomorphism $H_1(C; \mathbb{Z}) \hookrightarrow H_1(X; \mathbb{Z})$. Because $H_1(X; \mathbb{Z})$ is torsion-free, so are $H_1(C; \mathbb{Z})$ and $\pi_1(X, x)$. $\blacksquare$
