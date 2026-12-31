---
name: Countable tests for finite intersections in hereditarily separable spaces under PFA
kind: general
concerns:
  properties: [hereditarily-separable]
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.tests
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be [hereditarily separable](../properties/hereditarily-separable.md).
Let $\mathcal J$ be a family of sets closed under passing to subsets,
containing each singleton closure. Call $A$ small if $\overline A\in\mathcal J$
and large if no countable family of small sets covers $A$.
Suppose $X$ is large.

For every natural number $n$ there are a countable family $\mathcal F$
of nonsmall sets and a large set $T$ such that whenever $V_1,\ldots,V_n$
are open and each $A\cap V_i$ with $A\in\mathcal F$ is nonsmall,
$$
T\subseteq\overline{\bigcap_{i=1}^n V_i}.
$$

## Proof

**Restricting to neighbourhoods.**
For every large $S$ we claim that there are a countable family
$\mathcal E$ of nonsmall subsets of $S$ and a large $S'\subseteq S$
such that every open neighbourhood $U$ of each point of $S'$ satisfies
$A\setminus U$ small for some $A\in\mathcal E$.

Suppose this fails for $S$. Use the
[forcing with finite chains of countable supports](pfa-baire-spread-open-closures.md),
with points of $X$ as labels. A support must choose a point of $S$
outside every named set whose intersection with $S$ is small. For
each named set $D$ with $D\cap S$ nonsmall, record a countable dense
subset of $D\cap S$. This sample is nonsmall since its closure is
$\overline{D\cap S}$. The good sets in the forcing argument are the
nonsmall subsets of $S$.

For the countably many named good sets $\mathcal E$, the points
satisfying the asserted neighbourhood condition can be covered by
countably many small sets. Choose a point $x$ avoiding these as well
as the prescribed sets, using largeness of $S$. Choose an open
neighbourhood $U$ of $x$ with $A\setminus U$ nonsmall for every
$A\in\mathcal E$. The side condition allowing earlier points outside
$U$ thus preserves goodness of all named good sets. This is exactly
the choice needed to transfer finite patterns to a countable support.
The singleton condition holds since singleton closures belong to
$\mathcal J$.

As in the linked argument, PFA now yields a set $Y$ such that for
each countable $D\subseteq Y$ there is a point $x\in Y\setminus D$
with an open neighbourhood meeting $D$ only finitely often. But we
can successively remove countable dense subsets of the remainder of
$Y$. Taking $D$ to be their union, each neighbourhood of $x$ must
meet every one of these pairwise disjoint subsets. This proves the claim.

**Induction.**
For $n=0$ take $T=X$ and no tests. Given $T$ and $\mathcal F$ for
$n$, apply the claim to $T$, obtaining $T'$ and $\mathcal E$.
Use $\mathcal F\cup\mathcal E$ for $n+1$. If $x\in T'$ and $U$ is
an open neighbourhood of $x$, choose $A\in\mathcal E$ as above.
Since $A\cap V_{n+1}$ is nonsmall it cannot be contained in
$A\setminus U$. Thus $U\cap V_{n+1}$ meets $T$, so by induction it
meets the intersection of the first $n$ open sets. $\blacksquare$
