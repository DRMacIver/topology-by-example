---
name: "Rationally acyclic, Abelian fundamental group, Finitely generated fundamental group implies Finite fundamental group"
kind: implication
hypotheses: [rationally-acyclic, abelian-fundamental-group, finitely-generated-fundamental-group]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space whose fundamental group is [abelian](../properties/abelian-fundamental-group.md) and [finitely generated](../properties/finitely-generated-fundamental-group.md) has a [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

Let $X$ be such a space and $x \in X$. Since $X$ is rationally acyclic, it is path connected and
$H_1(X; \mathbb{Q}) = 0$.

*Every element of $H_1(X; \mathbb{Z})$ has finite order.* Let $z$ be an integral singular
$1$-cycle. Since $H_1(X; \mathbb{Q}) = 0$, there is a singular $2$-chain $c$ with rational
coefficients and $\partial c = z$. Only finitely many coefficients of $c$ are nonzero, so $mc$
has integer coefficients for some $m \ge 1$. Then $mz = \partial(mc)$ is the boundary of an
integral chain, so $m$ annihilates the class of $z$.

By the [Hurewicz theorem in degree one](degree-one-hurewicz.md), $H_1(X; \mathbb{Z})$ is
isomorphic to the abelianisation of $\pi_1(X, x)$, which is $\pi_1(X, x)$ itself. So
$\pi_1(X, x)$ is a finitely generated abelian group in which every element has finite order.
Such a group is finite, since each of its elements is a product of powers of the finitely many
generators, and each generator has only finitely many powers. $\blacksquare$
