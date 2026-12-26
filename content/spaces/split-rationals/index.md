---
name: Rational space with split branches
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitRationals.Point
  module: TopologyByExample.Spaces.SplitRationals
forms:
  subject: the rational space with split branches
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take $X=\mathbb Q$
and write $h(x)=|x|$ for the *height* of $x$.

A *branch* consists of two disjoint subsets $L_B,U_B$ of $X\setminus\{0\}$
and a real number $t_B$, its *cut*. Write $B=L_B\cup U_B$ for its support.
Every neighbourhood of $t_B$ in the usual real line contains the heights
of all but finitely many points of $B$. The *upper part* $U_B$ is infinite,
and $h(x)>t_B$ for every $x\in U_B$. The *lower part* $L_B$ may be empty.

Given a family $\mathcal B$ of branches, call $K\subseteq X$ *positive*
if for each $a>0$ and each finite $\mathcal F\subseteq\mathcal B$ there
is an $x\in K\setminus\bigcup\mathcal F$ with $0<h(x)<a$. A branch
*detects* $K$ if $L_B$ is infinite, $L_B\subseteq K$ and $U_B\cap K=\varnothing$.

Choose a [family of branches](results/branch-system.md) satisfying these
conditions.

* Any two distinct branches meet in only finitely many points.
* Every positive set of bounded height is detected by a branch.
* Every set of bounded height is detected by a branch or misses a
  whole branch of cut zero.
* For every countable subfamily of branches of cut zero there is a
  branch meeting every member of the subfamily.

A basic open set is obtained from a ray $\{x:h(x)<a\}$, for $a\in\mathbb R$,
by deleting finitely many points and finitely many branches. Each branch
deletion may retain finitely many points of its lower part. These sets
cover $X$. Intersections use the smaller cutoff and all the deletions.

Every interval of positive heights below the cutoff is represented in a
basic open set. Indeed, choose a smaller interval whose closure misses the
cuts of all the deleted branches. Only finitely many points of those
branches have heights in the smaller interval.

## Description

This [countable](countable.md) [$T_1$](t1.md) space is
[hyperconnected](hyperconnected.md) and [core-compact](core-compact.md).
The origin is [isolated in every compact subspace containing it](results/compact-sets.md)
but not in the whole space. Thus the space [fails $k_1$](k1-space.md).
The branches at cut zero also give a [$k$-cover with no countable
$k$-subcover](k-lindelof.md).
