---
name: Groupable ω-subcovers in closed subspaces
kind: general
concerns:
  properties: [omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_isClosedEmbedding
---
## Statement

If every open $\omega$-cover of $Y$ has a [groupable ω-subcover](../properties/omega-choose-groupable.md), then the same
holds for every closed subspace of $Y$.

## Proof

Let $X\subseteq Y$ be closed and let $\mathcal U$ be an open $\omega$-cover of $X$. For $U\in\mathcal U$ put
$U^*=U\cup(Y\setminus X)$. This is a proper subset of $Y$, and it is open since its complement $X\setminus U$ is closed in
$Y$. For a finite $F\subseteq Y$, some $U\in\mathcal U$ contains $F\cap X$, and then $F\subseteq U^*$. So the sets $U^*$ form
an open $\omega$-cover of $Y$, which has a groupable $\omega$-subcover $\mathcal V$. As $U^*\cap X=U$, the map
$V\mapsto V\cap X$ is injective on $\mathcal V$ and takes values in $\mathcal U$. It carries the disjoint finite blocks of
$\mathcal V$ to disjoint finite blocks. A finite subset of $X$ is contained in a member of each sufficiently late block of
$\mathcal V$, and hence of each sufficiently late block of the image. $\blacksquare$
