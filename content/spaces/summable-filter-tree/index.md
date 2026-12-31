---
name: Tree of the summable ideal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilterTree.SummableTree
  module: TopologyByExample.Theorems.FilterWords.CountableValues
forms:
  subject: the tree of the summable ideal
---
## Definition

*The tree of an ideal.* Let $N$ be a countable set. An *ideal* on $N$ is a family $I$ of subsets of $N$ that contains $\emptyset$, all subsets of its members and the union of any two of its members. The construction uses ideals $I$ with the following properties.

- $N\notin I$, and $I$ contains all finite subsets of $N$.
- (T) Every infinite subset of $N$ contains an infinite member of $I$.

Let $T(I)$ be the set of all finite sequences in $N$. For $s\in T(I)$ let $\operatorname{cone}(s)$ be the set of all finite sequences that have $s$ as an initial segment, including $s$ itself. A set $W\subseteq T(I)$ is open if for each $s\in W$ the set of all $n\in N$ with $\operatorname{cone}(s\frown n)\not\subseteq W$ belongs to $I$.

The sets $\operatorname{cone}(s)$ are open. For $J\in I$ put
$$
\operatorname{star}(s,J)=\{s\}\cup\bigcup_{n\in N\setminus J}\operatorname{cone}(s\frown n).
$$
These sets are open, and they form a neighbourhood base at $s$. So $T(I)$ is the [filter tree](../../theorems/filter-tree-monotonically-normal.md) of the filter $\{N\setminus J:J\in I\}$. Points are closed, since for $t\ne s$ there is at most one $n$ with $s\in\operatorname{cone}(t\frown n)$.

*Closures.* Let $A\subseteq T(I)$ and $s\notin A$. Put
$$
M_s(A)=\{n\in N:A\cap\operatorname{cone}(s\frown n)\ne\emptyset\}.
$$
Then $s\in\overline A$ if and only if $M_s(A)\notin I$. Indeed, $\operatorname{star}(s,J)$ does not meet $A$ if and only if $M_s(A)\subseteq J$.

*The example.* The *summable ideal* on $\mathbb N$ consists of all sets $S\subseteq\mathbb N$ with $\sum_{n\in S}\frac1{n+1}<\infty$. It contains all finite sets, but not $\mathbb N$. It satisfies (T), since every infinite set contains elements $n_0<n_1<\cdots$ with $n_k\ge2^k$. The space is $T(I)$ for the summable ideal $I$.

## Description

The space is [countable](countable.md) and has [countable $\pi$-weight](countable-pi-weight.md), and [only sequences that are eventually constant converge](sequentially-discrete.md). It has [countable fan tightness](countable-fan-tightness.md) and the [Reznichenko property](reznichenko.md). It has no isolated points and is [not a Baire space](baire.md).
