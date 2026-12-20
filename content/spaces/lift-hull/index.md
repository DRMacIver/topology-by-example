---
name: Ultrafilter lift space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LiftHull.Point
  module: TopologyByExample.Spaces.LiftHull.Examples
forms:
  subject: the ultrafilter lift space
---
## Definition

The points are well-founded rooted trees (trees with no infinite branch). Each vertex has a rational
height in $(0,1)$ and a real tag. It is either a leaf or has a sequence
of children indexed by $\mathbb N$ and carries an [ultrafilter](../../glossary/filter-and-ultrafilter.md) on
$\mathbb N$. Write $h(x)$ for the height at the root of $x$.

A non-leaf $x$ with children $u_n$ and ultrafilter $p$ is a *valid lift*
if $p$ is free (contains no finite set), the $u_n$ are pairwise distinct, and for some real
$c<h(x)$ we have $\{n:h(u_n)<c\}\in p$. For a set $A$ of trees define
its *hull* $H(A)=A\cup D(A)$ recursively. The descendants $D(A)$ are
the valid lifts with $\{n:u_n\in H(A)\}\in p$.

A *generator* consists of a countably infinite set $A$, a real level
$t_A$ and a choice of kind. For each neighbourhood of $t_A$, only
finitely many points of $A$ have heights outside that neighbourhood.
In the first kind they all satisfy $h(x)\le t_A$. In the second kind
they all satisfy $h(x)>t_A$. Order the priorities lexicographically by
level and then kind, with the first kind lower.

Choose a [maximal family of generators](results/maximal-family.md)
satisfying the following conditions.

1. It contains all generators of the first kind. It includes every
   infinite subset of each of its generators at the same level and kind.
2. For members $A,B$ of the family, $A$ misses $D(A)$. If $B$ has priority at most that of $A$,
   then $B\cap D(A)$ is finite.
3. For each $x$ in a member $A$ of the second kind there is a
   member $B$ of strictly lower level such that $x\notin D(B)$
   and $A\setminus D(B)$ is finite.

Basic opens are sets
$$
 U(a,L,P)=\{x:h(x)<a\}\setminus
 \left(P\cup\bigcup_{A\in L}H(A)\right)
$$
for $a\in\mathbb R$, a finite subfamily $L$ and finitely many points
$P$. They cover the space. Intersections take the smaller cutoff and
combine the exclusions.

## Description

This [$T_1$ space](t1.md) is [core-compact](core-compact.md) and
[coherent](coherent.md), yet [nowhere locally compact](nowhere-locally-compact.md).
The compact sets are [countable](results/compact-countable.md) and
[hereditarily compact](results/hereditarily-compact.md).
The latter property allows a [compact coherent extension](../compact-lift-hull/index.md).

One [injective sequence converges to every point](results/universal-sequence.md).
There is a [countable $\pi$-base](countable-pi-weight.md), but
[no singleton is a $G_\delta$](gdelta-points.md) and
[tightness is uncountable at every point](countable-tightness.md).
The same height cutoffs give a
[countable cover by sets way below the whole space](sigma-relatively-compact.md),
hence [a Markov strategy for the Menger game](../../theorems/sigma-relatively-compact-implies-markov-menger.md),
and [an obstruction to the $k$-Menger property](k-menger.md).
