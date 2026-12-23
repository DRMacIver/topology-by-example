---
name: 'Tree with a dotted Cantor set of ends'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, second-countable, not-countably-metacompact]
order: 8
witness: {Y: 'TopologyByExample.EndTree.Dotted', i: '(TopologyByExample.Refined.val : TopologyByExample.EndTree.Dotted → TopologyByExample.EndTree.Cantor)'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_dotted'
  not-compact: 'TopologyByExample.EndTree.dotted_not_compactSpace'
  second-countable: '⟨⟨TopologyByExample.Refined.mk _ fun _ ↦ false⟩, inferInstance⟩'
  not-countably-metacompact: 'TopologyByExample.EndTree.Dotted.not_countablyMetacompactSpace'
example: 'the tree with a dotted Cantor set of ends'
example_name: 'the tree with a dotted Cantor set of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with a dotted Cantor set of ends'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $Q\subseteq C$ be the countable set of all sequences with only finitely many nonzero digits. It is dense in $C$, and so is its complement. Let $Y$ be the set $C$ with the topology whose open sets are the sets $U$ such that every $x\in U$ has a neighbourhood $V$ in $C$ with $V\setminus Q\subseteq U$. So the sets $\{x\}\cup(V\setminus Q)$ form a neighbourhood base at $x$. The set $Q$ is closed and discrete in $Y$. If $\mathcal B$ is a countable base of $C$, then the sets $B\setminus Q$ and $\{q\}\cup(B\setminus Q)$ with $B\in\mathcal B$ and $q\in Q\cap B$ form a countable base of $Y$.

The space $Y$ is not countably metacompact, and in particular not compact. Let $q_0,q_1,\dots$ be the different elements of $Q$. The sets $U_n=(C\setminus Q)\cup\{q_n\}$ form a countable open cover of $Y$. Suppose that $\mathcal V$ is a point-finite open refinement. For every $n$ choose $V_n\in\mathcal V$ with $q_n\in V_n$. Then $V_n\subseteq U_n$, since no other set $U_m$ contains $q_n$. So the sets $V_n$ are different. For every $n$ there is an open set $O_n\subseteq C$ with $q_n\in O_n$ and $O_n\setminus Q\subseteq V_n$. The set $O_n\cup O_{n+1}\cup\cdots$ is open and dense in $C$, because it contains all but finitely many elements of the dense set $Q$ and $C$ has no isolated points. The sets $C\setminus\{q_n\}$ are open and dense as well. By the Baire category theorem there is a point $x\in C\setminus Q$ that belongs to all these unions. Then $x$ belongs to infinitely many of the sets $V_n$, a contradiction.

The identity map $i:Y\to C$ is continuous and injective, and its image is $C$. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [second countable](../../families/trees-with-refined-ends/values/second-countable.md), but [not countably metacompact](../../families/trees-with-refined-ends/values/not-countably-metacompact.md).
