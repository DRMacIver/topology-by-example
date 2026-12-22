---
name: "Column refinement of the Cantor set"
construction: base
lean:
  type: TopologyByExample.ColumnRefinementExamples.CantorColumn
  module: TopologyByExample.Spaces.ColumnRefinementExamples
forms:
  subject: the column refinement of the Cantor set
---
## Definition

Let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor set. Choose a countable dense set $R \subseteq C$, a continuous injection $d \colon C \to C$ and an injection $e \colon \mathbb{N} \times C \times C \to C$ whose range misses both $R$ and the range of $d$, such that for every nonempty open $U \subseteq C$ and every $N$ there is $j \ge N$ with $e(j, b, t) \in U$ for all $b, t \in C$. For $b \in C$ the *column* at $b$ is $\{e(j, b, t) : j \in \mathbb{N},\ t \in C\}$; distinct columns are disjoint.

Call $E \subseteq C$ *small* if $d^{-1}(E)$ is countable and there is $N$ such that $\{t : e(j, b, t) \in E\}$ is countable for all $j \ge N$ and all $b \in C$. In the refined topology a set $V \subseteq C$ is open if for every $x \in V$ there are an open set $U \ni x$ of the Cantor set and a small set $E$ with $x \notin E$ such that $V$ contains $U \setminus E$ if $x$ lies in no column, and contains the points of $U \setminus E$ in the column of $x$ otherwise.

Subsets and finite unions of small sets are small. Every countable set is small, since $d$ and $e$ are injective. Every open set of the Cantor set is open in the refined topology, as is seen by taking $E = \emptyset$. For $n \in \mathbb{N}$ let $L_n = \{e(n, b, t) : b, t \in C\}$ be the $n$-th *level*. It is small, since it misses the range of $d$ and contains no $e(j, b, t)$ with $j > n$.

## Description

The space has [cardinality $\mathfrak{c}$](cardinality-c.md), is [totally separated](totally-separated.md), [submetrizable](submetrizable.md), [pseudocompact](pseudocompact.md), and [anticompact](anticompact.md), yet is [not of second category](second-category.md), does [not have countable tightness](countable-tightness.md), is [not semiregular](semiregular.md), has [weight greater than $\mathfrak{c}$](weight-at-most-c.md), is [not Lindelöf](lindelof.md), is [not countably metacompact](countably-metacompact.md), and fails the [countable chain condition](countable-chain-condition.md).
