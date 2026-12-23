---
name: 'Tree with ends refined by removing columns and dots'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, first-countable, not-second-countable, lindelof, not-countably-metacompact]
order: 4
witness: {Y: 'TopologyByExample.EndTree.Columns ⊕ TopologyByExample.EndTree.Dotted', i: 'TopologyByExample.EndTree.sumMap TopologyByExample.EndTree.Columns.toCantor (TopologyByExample.Refined.val : TopologyByExample.EndTree.Dotted → TopologyByExample.EndTree.Cantor)'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_columns.sum TopologyByExample.EndTree.isEnds_dotted'
  not-compact: 'TopologyByExample.EndTree.not_compactSpace_sum TopologyByExample.EndTree.columns_not_compactSpace'
  first-countable: 'TopologyByExample.EndTree.columns_dotted_firstCountableTopology'
  not-second-countable: 'TopologyByExample.EndTree.columns_dotted_not_secondCountableTopology'
  lindelof: 'TopologyByExample.EndTree.columns_dotted_lindelofSpace'
  not-countably-metacompact: 'TopologyByExample.EndTree.columns_dotted_not_countablyMetacompactSpace'
example: 'the tree with ends refined by removing columns and dots'
example_name: 'the tree with ends refined by removing columns and dots'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with ends refined by removing columns and dots'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The space is given by the topological sum of two spaces.

*The columns.* Let $\mathbb N\cup\{\infty\}$ be a convergent sequence with its limit, and let $Y_0=C\times(\mathbb N\cup\{\infty\})$. For every $x\in C$ let $S_x=\{(x,n):n\in\mathbb N\}$. We give $Y_0$ the coarsest topology that is finer than the product topology and for which all sets $S_x$ are closed. Let $(x,p)\in Y_0$. If $y\ne x$, then $(x,p)$ has a neighbourhood in the product topology that is disjoint from $S_y$. So a point $(x,n)$ with $n\in\mathbb N$ has the same neighbourhoods as in the product topology, and the sets $U\setminus S_x$ for the neighbourhoods $U$ of $(x,\infty)$ in the product topology form a neighbourhood base at $(x,\infty)$. In particular, $Y_0$ is first countable.

The maps $x\mapsto(x,p)$ from $C$ to $Y_0$ are continuous for all $p\in\mathbb N\cup\{\infty\}$. So $Y_0$ is a union of countably many compact sets.

The space $Y_0$ is not second countable. Suppose that $\mathcal B$ is a countable base of $Y_0$, and let $\mathcal O$ be a countable base of $C$. For every $x\in C$ choose $B_x\in\mathcal B$ with $(x,\infty)\in B_x$ and $B_x\cap S_x=\varnothing$. Then choose $O_x\in\mathcal O$ with $x\in O_x$ and $n_x\in\mathbb N$ such that $(y,n_x)\in B_x$ for all $y\in O_x\setminus\{x\}$. Since $C$ is uncountable, there are different $x,y\in C$ with the same choices. Then $y\in O_y=O_x$, and so $(y,n_y)=(y,n_x)\in B_x=B_y$. This contradicts $B_y\cap S_y=\varnothing$. As a compact space with a continuous injective map into a second countable Hausdorff space is second countable, $Y_0$ is not compact.

For $p\in\mathbb N\cup\{\infty\}$ let $\mu(p)\in C$ be the sequence of zeros for $p=\infty$, and the sequence whose only nonzero digit has the index $p$ for $p\in\mathbb N$. The map $i_0:Y_0\to C$ sends $(x,p)$ to the sequence $x_0,\mu(p)_0,x_1,\mu(p)_1,\dots$ that alternates between $x$ and $\mu(p)$. It is continuous and injective, and its image is closed, since it is the image of the compact set $C\times\mu(\mathbb N\cup\{\infty\})$ under an embedding of $C\times C$ into $C$.

*The dotted Cantor set.* Let $Q\subseteq C$ be the countable set of all sequences with only finitely many nonzero digits. It is dense in $C$, and so is its complement. Let $Z$ be the set $C$ with the topology whose open sets are the sets $U$ such that every $x\in U$ has a neighbourhood $V$ in $C$ with $V\setminus Q\subseteq U$. So the sets $\{x\}\cup(V\setminus Q)$ form a neighbourhood base at $x$. The set $Q$ is closed and discrete in $Z$. If $\mathcal B$ is a countable base of $C$, then the sets $B\setminus Q$ and $\{q\}\cup(B\setminus Q)$ with $B\in\mathcal B$ and $q\in Q\cap B$ form a countable base of $Z$.

The space $Z$ is not countably metacompact, and in particular not compact. Let $q_0,q_1,\dots$ be the different elements of $Q$. The sets $U_n=(C\setminus Q)\cup\{q_n\}$ form a countable open cover of $Z$. Suppose that $\mathcal V$ is a point-finite open refinement. For every $n$ choose $V_n\in\mathcal V$ with $q_n\in V_n$. Then $V_n\subseteq U_n$, since no other set $U_m$ contains $q_n$. So the sets $V_n$ are different. For every $n$ there is an open set $O_n\subseteq C$ with $q_n\in O_n$ and $O_n\setminus Q\subseteq V_n$. The set $O_n\cup O_{n+1}\cup\cdots$ is open and dense in $C$, because it contains all but finitely many elements of the dense set $Q$ and $C$ has no isolated points. The sets $C\setminus\{q_n\}$ are open and dense as well. By the Baire category theorem there is a point $x\in C\setminus Q$ that belongs to all these unions. Then $x$ belongs to infinitely many of the sets $V_n$, a contradiction.

Let $Y$ be the topological sum of $Y_0$ and $Z$. Continuous injective maps of the two summands onto closed subsets of $C$ give such a map $i:Y\to C$: we send the two summands to alternating sequences $c_0,x_0,c_1,x_1,\dots$, where $x$ is the image in $C$ and $c$ is the sequence of zeros for the first summand and the sequence of ones for the second one. The identity map $Z\to C$ is continuous. The space $Y$ is first countable and Lindelöf, since both summands have these properties. It is not second countable, because $Y_0$ is a subspace. It is not compact and not countably metacompact, because $Z$ is a closed subspace. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [first countable](../../families/trees-with-refined-ends/values/first-countable.md) and [Lindelöf](../../families/trees-with-refined-ends/values/lindelof.md). It is [not second countable](../../families/trees-with-refined-ends/values/not-second-countable.md) and [not countably metacompact](../../families/trees-with-refined-ends/values/not-countably-metacompact.md).
