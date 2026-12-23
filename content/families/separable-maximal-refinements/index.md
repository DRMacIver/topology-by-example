---
name: Separable refinements by maximal codense ideals
parameters: a separable connected completely regular T₁ space $X$ with more than one point whose connected subsets are all nowhere dense or dense
conditions:
  - {id: escaping, statement: 'for every countable $D\subseteq X$ there are different points $q_0,q_1,\dots$ of $X\setminus D$ such that $\{q_k:k\ge n\}$ is dense in $X$ for every $n$', lean: '(TopologyByExample.HasEscapingDenseSequences X)'}
  - {id: pseudocompact, statement: '$X$ is pseudocompact', lean: 'TopologyByExample.PseudocompactSpace X'}
  - {id: not-pseudocompact, statement: '$X$ is not pseudocompact', lean: '¬TopologyByExample.PseudocompactSpace X'}
  - {id: continuum, statement: '$|X|=\mathfrak c$', lean: 'Cardinal.mk X = Cardinal.continuum'}
  - {id: power, statement: '$|X|=2^{\mathfrak c}$', lean: 'Cardinal.mk X = 2 ^ Cardinal.continuum'}
lean:
  binders: "(X : Type) [TopologicalSpace X] [T35Space X] [ConnectedSpace X] [Nontrivial X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.ConnectedDichotomySpace X]"
  space: "TopologyByExample.SeparableRefinement X"
  module: TopologyByExample.Operators.WidelyConnectedRefinements
forms:
  subject: a separable refinement by a maximal codense ideal
---
## Definition

Let $X$ be a separable connected completely regular T₁ space with more than one point. Suppose that every connected subset of $X$ is nowhere dense or dense. Let $D$ be a countable dense subset of $X$. The subsets of $X\setminus D$ form a codense ideal. It is [contained in a maximal codense ideal](../../theorems/maximal-codense-ideals.md) $\mathcal M$. The space is the [refinement of $X$ by $\mathcal M$](../../glossary/maximal-codense-ideal.md). So it has the underlying set $X$, and a set $W$ is open if for every $x\in W$ there are an open subset $U$ of $X$ with $x\in U$ and a set $E\in\mathcal M$ such that $U\setminus E\subseteq W$. We denote it by $X_{\mathcal M}$.

## Description

The space $X$ is a connected T₁ space with more than one point, so it has no isolated points. Hence points of $X$ are nowhere dense, and all finite sets are members of $\mathcal M$.

The refinement is [biconnected](values/biconnected.md) and has [no dispersion point](values/has-dispersion-point.md), but it has a [countable dispersion set](values/has-countable-dispersion-set.md). It is [functionally Hausdorff](values/functionally-hausdorff.md), [separable](values/separable.md), [anticompact](values/anticompact.md) and [countably tight](values/countable-tightness.md). It is [meagre in itself](values/second-category.md) and [countably metacompact](values/countably-metacompact.md), but it is [not Lindelöf](values/lindelof.md). The refinement of a pseudocompact space is [pseudocompact](values/pseudocompact.md).
