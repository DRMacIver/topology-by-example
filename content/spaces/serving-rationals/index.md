---
name: Rational space with countable branch tests
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ServingRationals.Point
  module: TopologyByExample.Spaces.ServingRationals
forms:
  subject: the rational space with countable branch tests
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take $X=\mathbb Q$
and give $x$ the *height* $h(x)=|x|$.

A *branch* has two disjoint parts $L_B,U_B\subseteq X\setminus\{0\}$ and a
real number $t_B$, its *cut*. Write $B=L_B\cup U_B$ for the support of
the branch. Every real neighbourhood of $t_B$ contains the heights of all
but finitely many points of $B$. The *upper part* $U_B$ is infinite, with
$h(x)>t_B$ for all $x\in U_B$. The *lower part* $L_B$ may be empty. A
branch *detects* a set $K$ if $L_B$ is infinite, $L_B\subseteq K$ and
$U_B\cap K=\varnothing$.

For a family $\mathcal B$ of branches, call a set *small* if it lies in
the union of finitely many branches in $\mathcal B$ and finitely many
points. A sequence $V=(V_n)_{n\in\mathbb N}$ of subsets of $X$ is
*available* if, for every $n$ and every $x\in V_n$, some $a>h(x)$ makes
$\{h<a\}\setminus V_n$ small. It *serves* a finite family $\mathcal F$
of branches if for every finite $P\subseteq X$ there is an $n$ with
$P\cup\bigcup\mathcal F\subseteq V_n$.

Choose a [family of branches](results/branch-system.md) with the
following properties.

* Distinct branches intersect in finite sets.
* Every set of bounded height that is not small is detected by a branch.
* For each available sequence $V$ there is a countable $\mathcal T\subseteq
  \mathcal B$ such that, for every finite $\mathcal F\subseteq\mathcal B$,
  if $V$ serves all subfamilies of $\mathcal F$ contained in $\mathcal T$
  then it serves $\mathcal F$.

A basic open set is a ray $\{h<a\}$ with finitely many points and finitely
many branches deleted. In each branch deletion one may retain finitely many
points of its lower part. These sets cover $X$. Intersections impose all
the deletions below the smaller cutoff.

Each basic open set contains a point with height in any prescribed open
interval of positive heights below the cutoff. Take a smaller interval
whose closure avoids the cuts of all deleted branches. Only finitely many
points of those branches have height in this smaller interval.

## Description

This [countable](countable.md) [$T_1$](t1.md) space is
[hyperconnected](hyperconnected.md) and [core-compact](core-compact.md).
It [fails $k_1$](k1-space.md) because the origin becomes isolated in
every compact subspace containing it. The countable tests for families
of branches give the [$k$-Rothberger property](k-rothberger.md).
