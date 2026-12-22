---
name: 'Large family of paired wings with two attached lines'
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.LinedWings.nonempty}
lean:
  type: TopologyByExample.LinedWings.Large
  module: TopologyByExample.Spaces.LinedPoset.Examples
forms:
  subject: 'the large family of paired wings with two attached lines'
---
## Definition

Let $I$ be a set of cardinality $2^{2^{\mathfrak c}}$. For each $i\in I$ take six points $e_i,x_i,y_i,a_i,b_i,c_i$, and take one further point $h$. Let $P$ be the set of all these points, and define subsets of $P$ by

* $N(h)=\{h\}\cup\{a_i:i\in I\}$,
* $N(e_i)=\{e_i,x_i,y_i,a_i,b_i,c_i\}$,
* $N(x_i)=\{x_i,a_i,b_i\}$ and $N(y_i)=\{y_i,a_i,c_i\}$,
* $N(p)=\{p\}$ for $p\in\{a_i,b_i,c_i\}$.

Put $R_0=\{h\}\cup\{x_i,a_i,b_i:i\in I\}$ and $R_1=\{h\}\cup\{y_i,a_i,c_i:i\in I\}$. For each $a\in\{0,1\}$ add points $\ell_{a,n}$ and $t_{a,n}$ for $n\in\mathbb Z$, and one point $s_a$. Let $X$ be the set of all these points, which are distinct. For $n\in\mathbb Z$ let
$$U_{a,n}=R_a\cup\{s_a\}\cup\{\ell_{a,m},t_{a,m}:m\ge n\}.$$

The sets $N(p)$ for $p\in P$, the sets $\{t_{a,n}\}$ and the sets $U_{a,n}$ form a base $\mathcal B$ for the topology of $X$. Indeed, they cover $X$, and the intersection of two of them is empty or again one of them. For distinct $i$ and $j$ the sets $N(e_i)$ and $N(e_j)$ are disjoint, and they contain the sets $N(p)$ for the other points $p$ with index $i$ and $j$. The sets $U_{a,m}$ and $U_{a,n}$ are nested, and both contain $N(h)$. The remaining intersections of sets with more than one element, neither of which contains the other, are
$$\begin{aligned}N(h)\cap N(e_i)=N(h)\cap N(x_i)=N(h)\cap N(y_i)=N(x_i)\cap N(y_i)&=N(a_i),\\ U_{1,n}\cap N(x_i)=U_{0,n}\cap N(y_i)&=N(a_i),\\ U_{0,n}\cap N(e_i)&=N(x_i),\\ U_{1,n}\cap N(e_i)&=N(y_i),\\ U_{0,m}\cap U_{1,n}&=N(h).\end{aligned}$$

The least neighbourhood of $p\in P$ is $N(p)$, that of $\ell_{a,n}$ is $U_{a,n}$, and the points $t_{a,n},a_i,b_i,c_i$ are isolated. The sets $U_{a,n}$ for $n\in\mathbb Z$ form a neighbourhood base at $s_a$, which has no least neighbourhood. Every nonempty open set contains an isolated point.

For points $x$ and $y$ write $x\le y$ if every neighbourhood of $x$ contains $y$. If $x\le y$, we also say that $y$ lies above $x$. This relation is reflexive and transitive. For distinct points $u$ and $v$ we have $u\le v$, written $u<v$, exactly in the following cases: $\ell_{a,m}<\ell_{a,n}$ for $m<n$; $\ell_{a,m}<s_a$; $\ell_{a,m}<t_{a,n}$ for $m\le n$; $\ell_{a,m}<p$ and $s_a<p$ for $p\in R_a$; and $p<q$ for distinct $p,q\in P$ with $q\in N(p)$. No two of these relations hold in opposite directions, so $\le$ is a partial order. A continuous map preserves $\le$.

## Description

The points $e_i$ form an [uncountable closed discrete set](countable-extent.md). The space is [collectionwise Hausdorff](collectionwise-hausdorff.md), [weakly Lindelöf](weakly-lindelof.md), [meta-Lindelöf](meta-lindelof.md) and [quasi-sober](quasi-sober.md). It is [contractible](contractible.md), its [covering dimension is finite](finite-dimensional.md), and it has [finitely many homeomorphism orbits](finitely-many-orbits.md). It has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and [no dense set of cardinality at most $\mathfrak c$](density-at-most-c.md).
