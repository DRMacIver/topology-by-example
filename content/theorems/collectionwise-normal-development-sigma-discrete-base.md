---
name: Sigma-discrete bases from collectionwise-normal developments
kind: general
status: lean
lean: TopologyByExample.sigmaDiscreteBase_of_development
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

Every [collectionwise-normal](fully-t4-implies-collectionwise-normal.md) space admitting a [development](development-discrete-closed-refinements.md) has a *$\sigma$-discrete base*, that is, a base which is a countable union of families discrete in the whole space.

## Proof

Write the development of the space $X$ as $(\mathcal{D}_m)_{m \in \mathbb{N}}$. For each $m \in \mathbb{N}$, the [discrete closed refinement theorem](development-discrete-closed-refinements.md) produces a sequence $(\mathcal{F}_{m, n})_{n \in \mathbb{N}}$ of discrete families of closed sets whose union covers $X$ and refines $\mathcal{D}_m$. For each $F \in \mathcal{F}_{m, n}$, choose $D_F \in \mathcal{D}_m$ with $F \subseteq D_F$. By [discrete open expansion in collectionwise-normal spaces](collectionwise-normal-discrete-open-expansions.md), each discrete closed family $\mathcal{F}_{m, n}$ expands to a discrete family $\mathcal{V}_{m, n} = \{V_F : F \in \mathcal{F}_{m, n}\}$ of open sets satisfying $F \subseteq V_F \subseteq D_F$. In particular, for every $m$, the union $\bigcup_{n \in \mathbb{N}} \mathcal{V}_{m, n}$ covers $X$.

Let $\mathcal{B} = \bigcup_{m, n \in \mathbb{N}} \mathcal{V}_{m, n}$. Because $\mathbb{N} \times \mathbb{N}$ is countable and each $\mathcal{V}_{m, n}$ is discrete in $X$, the family $\mathcal{B}$ is $\sigma$-discrete. To see that $\mathcal{B}$ is a base, let $x \in U$ with $U \subseteq X$ open. By the definition of a development, choose $m \in \mathbb{N}$ such that every member of $\mathcal{D}_m$ containing $x$ lies inside $U$. Since $\bigcup_{n \in \mathbb{N}} \mathcal{V}_{m, n}$ covers $X$, some $V_F \in \mathcal{V}_{m, n}$ contains $x$; then $x \in V_F \subseteq D_F \in \mathcal{D}_m$, so $D_F$ contains $x$ and hence $V_F \subseteq D_F \subseteq U$. $\blacksquare$
