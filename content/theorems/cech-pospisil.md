---
name: The Čech–Pospíšil lower-character theorem
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
references:
  - {source: juhasz-1980-cardinal, locator: 'pp. 60–61, Theorem 3.16'}
concerns:
  properties: [compact, t2]
---
## Statement

Let $X$ be a nonempty compact Hausdorff space and $\kappa$ an infinite
cardinal. If the [local character](local-character-bases.md) satisfies
$\chi(x,X)\ge\kappa$ for every $x\in X$, then $|X|\ge 2^\kappa$.

## Proof

*The countable case.* Suppose $\kappa=\aleph_0$. There are no isolated
points, since an isolated point has local character one. A closed set is
*perfect* if none of its points is isolated in that set. Starting with $X$,
construct a binary tree of nonempty perfect closed subsets with disjoint
children contained in their parent.

To split a perfect set $P$, choose distinct points of $P$ and open
neighbourhoods $U,V$ in $X$ with disjoint closures. The sets
$\overline{U\cap P}$ and $\overline{V\cap P}$ are nonempty closed subsets
of $P$ and are disjoint. They are perfect: points of $U\cap P$ are
accumulation points of $U\cap P$, since $U$ is open and $P$ is perfect;
every additional point in its closure is also an accumulation point.
The same argument applies to $V\cap P$.

Compactness gives a point in the nested intersection along each infinite
binary branch. Two branches first differing at a node lie in disjoint
children, so their selected points differ. There are $2^{\aleph_0}$ branches.

*Singleton intersections in compact spaces.* If a point $x$ is the
intersection of at most an infinite cardinal $\mu$ many open sets, shrink
each to a closed neighbourhood of $x$. Their intersection is still $\{x\}$.
The finite intersections of these closed neighbourhoods form a local base:
otherwise, outside some open neighbourhood of $x$, the resulting closed
sets would have the finite intersection property, contradicting compactness.
There are at most $\mu$ finite intersections, so $\chi(x,X)\le\mu$.

*The uncountable case.* Suppose $\aleph_0<\kappa$, and index stages by
the initial ordinal of cardinality $\kappa$. A *closed G-delta set* is a
closed set that is a countable intersection of open sets. For each binary
prefix $s:\alpha\to\{0,1\}$, let $F_s$ be the intersection of all the
closed G-delta sets selected by its earlier choices. Begin with
$F_{\varnothing}=X$.

At each stage $F_s$ is nonempty. For any finite collection of its defining
conditions, the last condition belongs to a cut previously chosen to meet
the node determined by all earlier conditions. Thus those finitely many
closed sets meet. Compactness gives the full intersection, including at
limit stages.

The set $F_s$ cannot be a singleton. It is the intersection of at most
$\max(\aleph_0,|\alpha|)<\kappa$ open sets, obtained by expressing each
of its closed G-delta conditions as a countable open intersection. The
preceding character bound would contradict $\chi(x,X)\ge\kappa$.
Choose distinct $x,y\in F_s$. A continuous function $f:X\to[0,1]$ with
$f(x)=0$ and $f(y)=1$ gives disjoint closed G-delta sets
$f^{-1}(\{0\})$ and $f^{-1}(\{1\})$. Use these as the next two cuts.
Each meets $F_s$, so both children are nonempty.

This recursion defines every level below $\kappa$. Along any full binary
branch, the closed conditions again have the finite intersection property,
so compactness gives a point in their intersection. At the first index
where two branches differ they have the same earlier prefix and choose
opposite members of the same disjoint cut. Their selected points are
therefore different. The $2^\kappa$ branches give $2^\kappa$ distinct
points of $X$. $\blacksquare$
