---
name: Countable branch space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableCoreExample.Point
  module: TopologyByExample.Spaces.CountableBranchFrechet
forms:
  subject: the countable branch space
---
## Definition

Let $X=\mathbb Q\times\mathbb N\times\mathbb N$. The *height* of
$x=(q,i,j)$ is $h(x)=q$. A *fibre* consists of all points with prescribed
$q$ and $i$. Basic open sets are lower rays $\{x:h(x)<a\}$, for real $a$,
with finitely many points and finitely many of the following branches removed.

*Indexing the branches.* For $K\subseteq X$ put
$$
D_K=\{q\in\mathbb Q:\text{some fibre at height }q\text{ misses }K\}.
$$
Use as indices all $K$ for which $D_K$ is nonempty and bounded below.
Write $t_K=\inf D_K$. Fix an injection $d:X\to\mathbb N$ and an
injective coding of pairs consisting of a natural number and a finite set
of natural numbers by natural numbers. Let $c_K(n)$ code the pair
$$
(n,\{d(x):x\in K,\ d(x)<n\}).
$$

*Choosing the points.* For each index $K$ and $n\in\mathbb N$ choose
two points as follows.

* Choose $l_n\in K$ of height strictly between $t_K-1/(n+1)$ and $t_K$
  with second coordinate $c_K(n)$. Every fibre below $t_K$ meets $K$.
* Choose $u_n\notin K$ with height in $[t_K,t_K+1/(n+1))$ and last
  coordinate $2c_K(n)$. Such a point exists because some height in this
  interval has a fibre missing $K$.

The *branch* $B_K$ is the union of the two ranges. Neither sequence
repeats a point. Different branches have finite intersection. Indeed,
if the cuts differ, the heights of the two branches tend to different
limits. If the cuts agree, a lower point cannot equal an upper point.
Coinciding lower points or coinciding upper points require equal codes,
which is possible only until the codes record a point in the symmetric
difference of the two indices.

*The basis.* Intersections of two basic sets have the smaller cutoff
and the combined deletions. These sets cover $X$, and each branch is
closed since its complement is a union of basic sets. Every basic set
with cutoff $a$ meets every fibre of height $q<a$. Indeed, each deleted
branch has only finitely many lower points at that height, and all upper
points have even last coordinate. Some odd label therefore survives.

## Description

The space is [countable](countable.md), [$T_1$](t1.md) and
[hyperconnected](hyperconnected.md). It is [core-compact](core-compact.md),
yet [every compact subset has empty interior](nowhere-locally-compact.md).
The two sequences in a branch also show why the space
[fails coherence](coherent.md). The family of branches prevents
[first countability](first-countable.md).
