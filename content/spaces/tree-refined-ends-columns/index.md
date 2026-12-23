---
name: 'Tree with ends refined by removing columns'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, first-countable, not-second-countable, sigma-compact]
order: 1
witness: {Y: 'TopologyByExample.EndTree.Columns', i: 'TopologyByExample.EndTree.Columns.toCantor'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_columns'
  not-compact: 'TopologyByExample.EndTree.columns_not_compactSpace'
  first-countable: 'inferInstance'
  not-second-countable: 'TopologyByExample.EndTree.Columns.not_secondCountableTopology'
  sigma-compact: 'inferInstance'
example: 'the tree with ends refined by removing columns'
example_name: 'the tree with ends refined by removing columns'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with ends refined by removing columns'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $\mathbb N\cup\{\infty\}$ be a convergent sequence with its limit, and let $Y=C\times(\mathbb N\cup\{\infty\})$. For every $x\in C$ let $S_x=\{(x,n):n\in\mathbb N\}$. We give $Y$ the coarsest topology that is finer than the product topology and for which all sets $S_x$ are closed. Let $(x,p)\in Y$. If $y\ne x$, then $(x,p)$ has a neighbourhood in the product topology that is disjoint from $S_y$. So a point $(x,n)$ with $n\in\mathbb N$ has the same neighbourhoods as in the product topology, and the sets $U\setminus S_x$ for the neighbourhoods $U$ of $(x,\infty)$ in the product topology form a neighbourhood base at $(x,\infty)$. In particular, $Y$ is first countable.

The maps $x\mapsto(x,p)$ from $C$ to $Y$ are continuous for all $p\in\mathbb N\cup\{\infty\}$. So $Y$ is a union of countably many compact sets.

The space $Y$ is not second countable. Suppose that $\mathcal B$ is a countable base of $Y$, and let $\mathcal O$ be a countable base of $C$. For every $x\in C$ choose $B_x\in\mathcal B$ with $(x,\infty)\in B_x$ and $B_x\cap S_x=\varnothing$. Then choose $O_x\in\mathcal O$ with $x\in O_x$ and $n_x\in\mathbb N$ such that $(y,n_x)\in B_x$ for all $y\in O_x\setminus\{x\}$. Since $C$ is uncountable, there are different $x,y\in C$ with the same choices. Then $y\in O_y=O_x$, and so $(y,n_y)=(y,n_x)\in B_x=B_y$. This contradicts $B_y\cap S_y=\varnothing$. As a compact space with a continuous injective map into a second countable Hausdorff space is second countable, $Y$ is not compact.

For $p\in\mathbb N\cup\{\infty\}$ let $\mu(p)\in C$ be the sequence of zeros for $p=\infty$, and the sequence whose only nonzero digit has the index $p$ for $p\in\mathbb N$. The map $i:Y\to C$ sends $(x,p)$ to the sequence $x_0,\mu(p)_0,x_1,\mu(p)_1,\dots$ that alternates between $x$ and $\mu(p)$. It is continuous and injective, and its image is closed, since it is the image of the compact set $C\times\mu(\mathbb N\cup\{\infty\})$ under an embedding of $C\times C$ into $C$. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [first countable](../../families/trees-with-refined-ends/values/first-countable.md) and [$\sigma$-compact](../../families/trees-with-refined-ends/values/sigma-compact.md), but [not second countable](../../families/trees-with-refined-ends/values/not-second-countable.md).
