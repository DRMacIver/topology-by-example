---
name: Franklin's compactum
aliases: [One-point compactification of a Mrówka $\Psi$-space]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FranklinCompact.nonempty_space
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.FranklinCompact.nontrivial
lean:
  type: TopologyByExample.FranklinCompact.Space
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: Franklin's compactum
---
## Definition

Let $\mathcal{A}$ be a maximal almost disjoint family of infinite subsets of $\mathbb{N}$ extending the continuum-sized almost disjoint family of infinite branches in the binary tree $2^{<\omega}$, so that $|\mathcal{A}| = \mathfrak{c}$. Form the locally compact Mrówka space $\Psi(\mathcal{A}) = \mathbb{N} \sqcup \mathcal{A}$, in which each $n \in \mathbb{N}$ is isolated and a basic open neighbourhood of $A \in \mathcal{A}$ has the form $\{A\} \cup (A \setminus F)$ for finite $F \subseteq \mathbb{N}$. **Franklin's compactum** is the Alexandroff one-point compactification $X = \Psi(\mathcal{A}) \cup \{\infty\}$.

## Description

Franklin's compactum is a [compact](compact.md), [Hausdorff](t2.md), [separable](separable.md), [scattered](scattered.md) space of [cardinality at most continuum](cardinality-at-most-c.md) that is [sequential](sequential.md) yet [not Fréchet–Urysohn](frechet-urysohn.md), witnessing the strict gap between these two convergence properties even among separable scattered compacta. Because $\mathcal{A}$ is an uncountable closed discrete subspace of $\Psi(\mathcal{A})$, Franklin's compactum is [not hereditarily separable](hereditarily-separable.md) and [not completely normal](completely-normal.md); moreover, it is [not dyadic](dyadic.md).
