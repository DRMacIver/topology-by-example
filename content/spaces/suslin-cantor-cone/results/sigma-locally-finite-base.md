---
name: No sigma-locally finite base
status: lean
lean: TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
axioms: [binary-souslin-tree]
---
## Statement

The cone $X$ has no [σ-locally finite base](../../../properties/sigma-locally-finite-base.md).

## Proof

Suppose for contradiction that $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a base for $X$ with each $\mathcal{B}_n$ locally finite. Because $X$ is [compact](../compact.md), any locally finite family of nonempty subsets of $X$ is finite: each point has an open neighbourhood meeting only finitely many members of the family, and finitely many such neighbourhoods cover $X$. After discarding $\emptyset$ if it appears, each $\mathcal{B}_n$ is finite, so $\mathcal{B}$ is countable. Choosing one point from each nonempty member of $\mathcal{B}$ would give a countable dense subset of $X$, contradicting that $X$ is [not separable](../separable.md). $\blacksquare$
