---
name: Trees with identified ends
aliases: []
parameters: 'a set $B$ of points of the tree'
conditions:
  - {id: all-ends, statement: '$B$ is the set of all points of the tree', lean: 'B = Set.univ'}
  - {id: no-other-ends, statement: '$B$ is empty', lean: 'B = ∅'}
lean:
  binders: "(B : Set TopologyByExample.BranchingSequences.Seqs)"
  space: "TopologyByExample.BranchingSequences.GluedTree B"
  module: TopologyByExample.Spaces.GluedBranchingSequences
forms:
  subject: a tree with identified ends
---
## Definition

Let $e:\mathbb Q\to\mathbb N$ be an injective map. We define a function $\sigma:\mathbb R\to\mathbb R$. If $q$ is a positive rational number, then $\sigma(q)$ is the smaller one of the numbers $q$ and $1/(e(q)+1)$. At all other points $\sigma$ is zero. Let
$$T=\{(t_0,t_1,t_2,\dots)\in[0,1]^{\mathbb N}: t_{i+1}\le\sigma(t_i)\text{ for all }i\in\mathbb N\}$$
with the subspace topology of the product topology. This space is a tree: the points $(t_0,0,0,\dots)$ form an interval, an interval of the length $\sigma(q)$ is attached at every point $(q,0,0,\dots)$ with a positive rational number $q$, and so on.

For $n\in\mathbb N$ let $T_n$ be the set of all $t\in T$ with $t_i=0$ for all $i>n$. An *end* is a point $t\in T$ with $t_i>0$ for all $i\in\mathbb N$. We choose countably many pairs $(x_i,y_i)$ of ends with $i\in I$ as in the theorem on [pairs of points near closed sets](../../theorems/pairs-of-points-near-closed-sets.md) for the sets $K_n=T_n$. The assumptions of this theorem are proved below.

Let $B\subseteq T$ be a set, and let $L$ be the subspace of $T$ that consists of all points that are not ends, all points $x_i$ and $y_i$ with $i\in I$, and all points of $B$. The **tree with identified ends** given by $B$ is the space that arises from $L$ by [identifying the points of the pairs](../../glossary/identified-pairs-of-points.md) $(x_i,y_i)$. We write $W^\circ$ for the basic open set of this space that is given by an open set $W\subseteq L$.

## Description

*The function $\sigma$.* We have $0\le\sigma(u)\le u$ for all $u\ge0$. The value $\sigma(q)$ is a positive rational number for every positive rational number $q$. For every $\varepsilon>0$ there are only finitely many $u$ with $\sigma(u)\ge\varepsilon$. So the elements of $T$ are decreasing sequences, and all coordinates after a zero are zero. Hence the points of $T$ that are not ends are exactly the points of $\bigcup_nT_n$, and the sets $T_n$ increase with $n$ and are closed.

*The space $T$ is compact and metrizable.* It is enough to show that $T$ is closed in $[0,1]^{\mathbb N}$. Let $t\in[0,1]^{\mathbb N}$ with $t_{i+1}>\sigma(t_i)$, and choose $\varepsilon$ with $\sigma(t_i)<\varepsilon<t_{i+1}$. Only finitely many $u$ satisfy $\sigma(u)\ge\varepsilon$, and $t_i$ is not one of them. So all $s$ close to $t$ satisfy $\sigma(s_i)<\varepsilon<s_{i+1}$.

*Neighbourhoods in $T$.* Let $t\in T$ and $t_{i+1}>0$. Then all $s\in T$ close to $t$ satisfy $s_i=t_i$. For they satisfy $\sigma(s_i)\ge s_{i+1}>t_{i+1}/2$, and only finitely many values of $s_i$ are possible. For $n\in\mathbb N$ and $\varepsilon,\eta>0$ let
$$N(t,n,\varepsilon,\eta)=\{s\in T: s_i=t_i\text{ for all }i<n,\ |s_n-t_n|<\varepsilon,\ s_{n+1}<\eta\}.$$
This set is open if $n=0$ or $\varepsilon\le t_n$. For $n=0$ this is clear. If $n>0$ and $\varepsilon\le t_n$, then every element $s$ satisfies $s_n>0$. So $s_{i+1}\ge s_n>0$ for all $i<n$, and all points close to $s$ have the same coordinates as $s$ at all indices $i<n$. We call the sets with this property and with $t_{n+1}<\eta$ *basic neighbourhoods* of $t$. Every neighbourhood of $t$ contains a basic neighbourhood. If $t$ is an end, we take $n$ large, $\varepsilon=t_n$ and $\eta=2$. If $t$ is not an end, we take the least $n$ with $t_{n+1}=0$, and small $\varepsilon$ and $\eta$. All coordinates of $s\in N(t,n,\varepsilon,\eta)$ after $n$ are less than $\eta$ in this case.

*Paths.* Let $N(t,n,\varepsilon,\eta)$ be a basic neighbourhood, and let $c=(t_0,\dots,t_n,0,0,\dots)$. This point belongs to the neighbourhood. Every point $s$ of the neighbourhood is joined to $c$ by a path in the neighbourhood such that no point of the path except possibly $s$ is an end. The path first moves the coordinates $s_i$ with $i>n$ to zero. The coordinate with the index $i$ moves in the time between $1/(i+3)$ and $1/(i+2)$, so that it does not move before all later coordinates are zero. Every coordinate is a continuous function of the time. So this is a path, and all its points after the time $0$ have only finitely many nonzero coordinates. At the time $1/2$ it has reached $(s_0,\dots,s_n,0,0,\dots)$, and then it moves the coordinate $s_n$ to $t_n$ on a straight line. All these points belong to $T$. The whole space $T$ is the basic neighbourhood $N(0,0,2,2)$ of the zero sequence. In this case the paths that start in $T_n$ do not leave $T_n$. So the sets $T_n$ are connected.

*The points that are not ends are dense in $T$,* since every basic neighbourhood contains such a point $c$.

*Every nonempty open subset of $T$ contains infinitely many ends.* It contains a basic neighbourhood $N(t,n,\varepsilon,\eta)$. There are infinitely many positive rational numbers $q$ with $|q-t_n|<\varepsilon$ and $\sigma(q)<\eta$ such that $(t_0,\dots,t_{n-1},q,0,0,\dots)\in T$: if $t_n>0$, we take $q$ slightly smaller than $t_n$, and if $t_n=0$, then $n=0$ and we take small numbers $q$. For all these $q$ the sequence $(t_0,\dots,t_{n-1},q,\sigma(q),\sigma(\sigma(q)),\dots)$ is an end that belongs to the neighbourhood.

So the theorem on [pairs of points near closed sets](../../theorems/pairs-of-points-near-closed-sets.md) gives the pairs in the definition.

The spaces of the family are [Hausdorff](values/t2.md), [second countable](values/second-countable.md) and [semiregular](values/semiregular.md). They are [path connected](values/path-connected.md) and [locally path connected](values/locally-path-connected.md), and yet they are [strongly connected](values/strongly-connected.md). They have a [countable subset whose complement is totally disconnected](values/has-countable-dispersion-set.md).
