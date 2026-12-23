---
name: Compact semiregular T₁ Rothberger spaces are Baire
kind: implication
hypotheses: [compact, semiregular, t1, rothberger]
conclusion: baire
status: lean
lean: TopologyByExample.CompactSemiregularRothberger.baireSpace
---
## Statement

Every [compact](../properties/compact.md) [semiregular](../properties/semiregular.md) [T₁](../properties/t1.md)
[Rothberger](../properties/rothberger.md) space is [Baire](../properties/baire.md). In fact its isolated points are
dense.

## Proof

If the isolated points are dense, then every dense open set contains all of them, so the space is Baire. Suppose that
some nonempty open set $G$ contains no isolated point.

*One set and one point.* Let $V\subseteq G$ be nonempty and open, and let $x\in X$. The set $V$ has a point $y\ne x$,
as otherwise $x$ would be an isolated point in $G$. Choose a regular open set $O$ with $x\in O$ and $y\notin O$. If
$V\subseteq\overline O$, then $y\in V\subseteq\operatorname{int}\overline O=O$, which is false. So
$W=V\setminus\overline O$ is a nonempty open subset of $V$ disjoint from $O$.

*Finitely many sets.* Let $\mathcal F$ be a finite family of nonempty open subsets of $G$. For each $x$ intersect the
neighbourhoods $O$ obtained for the members of $\mathcal F$, and use compactness to cover $X$ by a finite family
$\mathcal U$ of these intersections. The corresponding sets $W$ form a finite family $\mathcal F'$ of nonempty open
subsets of $G$ such that for all $V\in\mathcal F$ and $O\in\mathcal U$ some $W\in\mathcal F'$ satisfies
$W\subseteq V\setminus O$.

*The covers.* Start with $\mathcal F_0=\{G\}$ and repeat this step to get finite families $\mathcal F_n$ and open
covers $\mathcal U_n$. As $X$ is Rothberger, there are $O_n\in\mathcal U_n$ whose union is $X$. Put $V_0=G$ and choose
$V_{n+1}\in\mathcal F_{n+1}$ with $V_{n+1}\subseteq V_n\setminus O_n$. By compactness there is a point $z$ in all the
closures $\overline{V_n}$. It lies in some $O_n$. But $O_n$ is open and disjoint from $V_{n+1}$, so it is disjoint from
$\overline{V_{n+1}}$, a contradiction. $\blacksquare$
