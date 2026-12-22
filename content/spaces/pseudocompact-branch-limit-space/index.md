---
name: Pseudocompact space of branches and limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchLimits.Space
  module: TopologyByExample.Spaces.BranchLimits
forms:
  subject: the pseudocompact space of branches and limits
---
## Definition

Let $T$ be the set of finite sequences of zeros and ones, whose elements we call *nodes*, and let $C=\{0,1\}^{\mathbb N}$, whose
elements we call *branches*. For $x\in C$ let $x|n\in T$ be the sequence of the first $n$ terms of $x$. Give $C$ the product
topology when we speak of limits and accumulation points of branches.

Let $I$ be the set of pairs $(d,n)$ in which $n\in\mathbb N$ and $d$ is a sequence of branches whose set of terms has
$\mathfrak c$ accumulation points in $C$. There are $\mathfrak c$ sequences of branches, so $|I|\leq\mathfrak c$. By transfinite recursion along a well-ordering of $I$ in which every element has fewer than
$\mathfrak c$ predecessors we choose for each $i=(d,n)\in I$ an accumulation point $z_i$ of the set of terms of $d$, in such a way that $z_i\neq z_{i'}$
for $i\neq i'$. For each $i=(d,n)$ choose a sequence $x_{i,0},x_{i,1},\dots$ of terms of $d$ that are all different from $z_i$ and that converge to $z_i$. For
$k\in\mathbb N$ choose $\delta_{i,k}\geq k$ such that $x_{i,k}$ and $z_i$ differ at some index less than $\delta_{i,k}$, and let
$$
B_{i,k}=\{x_{i,k}\}\cup\{x_{i,k}|n:n\geq\delta_{i,k}\}.
$$

Let $\Lambda=T\cup C\cup I$, where the three sets are taken to be disjoint, with the following topology. The nodes are isolated. A branch $x$ has the neighbourhood base of
sets $\{x\}\cup\{x|n:n\geq m\}$ with $m\in\mathbb N$. An element $i\in I$ has the neighbourhood base of sets $\{i\}\cup\bigcup_{k\geq m}B_{i,k}$ with
$m\in\mathbb N$. All these sets are open, since $B_{i,k}$ is itself a basic neighbourhood of the branch $x_{i,k}$.

Call a set $M\subseteq T$ *scarce* if it is infinite and every point of $\Lambda$ has a neighbourhood that contains only finitely many elements of $M$. By Zorn's lemma there is a maximal family $\mathcal M$ of scarce sets such that the intersection of any
two distinct elements of $\mathcal M$ is finite. The points of the space are those of $\Lambda$ and the elements of $\mathcal M$, where $\mathcal M$ is taken to be disjoint from $\Lambda$. The points of $\Lambda$ have the same neighbourhood bases as before, and $M\in\mathcal M$ has the neighbourhood base of sets $\{M\}\cup(M\setminus F)$ with $F$
finite.

## Description

The space is [locally compact](locally-compact.md), [zero-dimensional](zero-dimensional.md), [first countable](first-countable.md),
[separable](separable.md) and [scattered](scattered.md), but it is [not countably metacompact](countably-metacompact.md). It is [pseudocompact](pseudocompact.md).
