---
name: 'Tree of finite subsets of a large ordinal'
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DescendingTree.nonempty}
lean:
  type: TopologyByExample.DescendingTree TopologyByExample.DescendingTree.Large
  module: TopologyByExample.Spaces.DescendingTree
forms:
  subject: 'the tree of finite subsets of a large ordinal'
---
## Definition

Let $\lambda$ be the least ordinal of cardinality greater than $2^{\mathfrak c}$. For a nonempty finite set $s\subseteq\lambda$ let the *parent* of $s$ be $s'=s\setminus\{\min s\}$. Joining each nonempty finite set to its parent gives a tree whose vertices are the finite subsets of $\lambda$. The children of $s$ are the sets $s\cup\{\beta\}$ with $\beta$ smaller than every element of $s$.

The space $X$ has the following points.

* A *vertex* $v_s$ for each finite set $s\subseteq\lambda$.
* An *edge point* $e_s$ and a *private point* $p_s$ for each nonempty finite set $s\subseteq\lambda$.

Order $X$ by $v_s\le p_s$, $v_s\le e_s$ and $v_{s'}\le e_s$ for each nonempty $s$; no other two distinct points are comparable. The open sets are the [upper sets](../../glossary/specialisation-preorder.md) of this partial order, that is, the sets which contain $y$ whenever they contain some $x\le y$.

The edge points and private points are isolated. The least neighbourhood $U_s$ of $v_s$ consists of $v_s$, the edge points of all edges at $s$, and $p_s$ if $s$ is nonempty. The sets $U_s$ cover $X$. A private point $p_s$ belongs to $U_t$ only for $t=s$, an edge point $e_s$ belongs to $U_t$ only for $t=s$ and $t=s'$, and a vertex $v_s$ belongs to $U_t$ only for $t=s$.

## Description

The space is [contractible](contractible.md) and [rigid](rigid.md). Its [covering dimension is finite](finite-dimensional.md), and it is [metacompact](metacompact.md), [quasi-sober](quasi-sober.md) and [semiregular](semiregular.md). Since the uncountably many private points are isolated and lie in different sets $U_s$, it is not [weakly Lindelöf](weakly-lindelof.md). It has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and [no dense set of cardinality at most $\mathfrak c$](density-at-most-c.md).
