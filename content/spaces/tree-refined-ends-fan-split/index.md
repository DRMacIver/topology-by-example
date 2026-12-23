---
name: 'Tree with a countable fan and a split Cantor set of ends'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, not-first-countable, frechet-urysohn, not-sigma-compact, lindelof, perfect]
order: 5
witness: {Y: 'TopologyByExample.EndTree.Pt TopologyByExample.EndTree.fan ⊕ TopologyByExample.EndTree.Split', i: 'TopologyByExample.EndTree.sumMap (TopologyByExample.EndTree.mark TopologyByExample.EndTree.fan) (Sum.elim Subtype.val Subtype.val : TopologyByExample.EndTree.Split → TopologyByExample.EndTree.Cantor)'}
witness_proofs:
  ends: '(TopologyByExample.EndTree.isEnds_mark TopologyByExample.EndTree.fan_le_cofinite).sum TopologyByExample.EndTree.isEnds_split'
  not-compact: 'TopologyByExample.EndTree.not_compactSpace_sum TopologyByExample.EndTree.fan_not_compactSpace'
  not-first-countable: 'TopologyByExample.EndTree.fan_split_not_firstCountableTopology'
  frechet-urysohn: 'TopologyByExample.EndTree.fan_split_frechetUrysohnSpace'
  not-sigma-compact: 'TopologyByExample.EndTree.fan_split_not_sigmaCompactSpace'
  lindelof: 'TopologyByExample.EndTree.fan_split_lindelofSpace'
  perfect: 'TopologyByExample.EndTree.fan_split_isGδ'
example: 'the tree with a countable fan and a split Cantor set of ends'
example_name: 'the tree with a countable fan and a split Cantor set of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with a countable fan and a split Cantor set of ends'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The space is given by the topological sum of two spaces.

*The fan.* We number the elements of $\mathbb N\times\mathbb N$, and write $\langle m,n\rangle\in\mathbb N$ for the number of $(m,n)$. Let $\mathcal F$ be the set of all $A\subseteq\mathbb N$ such that for every $m$ almost all numbers $\langle m,n\rangle$ with $n\in\mathbb N$ belong to $A$. The space $Y_0=\mathbb N\cup\{\infty\}$ has the following topology. All points of $\mathbb N$ are isolated, and a set that contains $\infty$ is open if its intersection with $\mathbb N$ belongs to $\mathcal F$. The map $i_0:Y_0\to C$ has the value the sequence of zeros for $p=\infty$, and the sequence whose only nonzero digit has the index $p$ for $p\in\mathbb N$. It is injective. It is continuous at $\infty$, since for every $m$ the digit with index $m$ of $i_0(n)$ is $0$ for all $n\ne m$, and $\mathcal F$ contains all sets with finite complement. Moreover, its image is the closed set of all sequences with at most one nonzero digit.

The space $Y_0$ is countable, and it is Hausdorff because $i_0$ is continuous and injective. So it is Lindelöf, and every subset is a countable intersection of open sets, namely of the complements of the points outside it. It is not compact, since the numbers $\langle m,0\rangle$ form an infinite closed discrete subset. It is Fréchet–Urysohn. For if $\infty$ is in the closure of a set $A\subseteq\mathbb N$, then the complement of $A$ does not belong to $\mathcal F$. So there is some $m$ such that $\langle m,n\rangle\in A$ for infinitely many $n$, and these numbers form a sequence that converges to $\infty$. It is not first countable. Let $A_0,A_1,\dots$ be elements of $\mathcal F$. For every $m$ choose some $n_m$ with $\langle m,n_m\rangle\in A_m$. The complement of the set of all numbers $\langle m,n_m\rangle$ belongs to $\mathcal F$, but it contains no $A_m$.

*The split Cantor set.* Let $Q\subseteq C$ be the countable set of all sequences with only finitely many nonzero digits. It is dense in $C$, and so is its complement. Let $Z$ be the topological sum of the subspaces $C\setminus Q$ and $Q$ of $C$. The identity map $Z\to C$ is continuous. The space $Z$ is metrizable and second countable, so every closed subset is a countable intersection of open sets. It is not $\sigma$-compact, and in particular not compact. For otherwise its closed subspace $C\setminus Q$ would be a union of countably many compact sets $K_n$. The complements of the sets $K_n$ in $C$ are open, and they are dense, since they contain $Q$. The complements of the points of the countable set $Q$ are open and dense as well. By the Baire category theorem some point of $C\setminus Q$ would belong to none of the sets $K_n$.

Let $Y$ be the topological sum of $Y_0$ and $Z$. Continuous injective maps of the two summands onto closed subsets of $C$ give such a map $i:Y\to C$: we send the two summands to alternating sequences $c_0,x_0,c_1,x_1,\dots$, where $x$ is the image in $C$ and $c$ is the sequence of zeros for the first summand and the sequence of ones for the second one. The space $Y$ is Fréchet–Urysohn and Lindelöf, and all of its closed subsets are countable intersections of open sets, since both summands have these properties. It is not first countable, because $Y_0$ is a subspace. It is not $\sigma$-compact, and in particular not compact, because $Z$ is a closed subspace. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [Fréchet–Urysohn](../../families/trees-with-refined-ends/values/frechet-urysohn.md), but [not first countable](../../families/trees-with-refined-ends/values/not-first-countable.md). It is [Lindelöf](../../families/trees-with-refined-ends/values/lindelof.md) and [countably metacompact](../../families/trees-with-refined-ends/values/countably-metacompact.md), but [not $\sigma$-compact](../../families/trees-with-refined-ends/values/not-sigma-compact.md).
