---
name: 'Simultaneous Borel decisions on a compact set with an uncountable section'
kind: general
concerns:
  spaces: [cantor-set, baire-space]
status: lean
lean: TopologyByExample.IdealForcing.Representation.countable_section_decide
---
## Statement

Write $X=\mathbb N^{\mathbb N}$ and $Y=2^{\mathbb N}$. For
$B\subseteq X\times Y$ put $B_x=\{y:(x,y)\in B\}$.
Let $S\subseteq X$, let $B$ be Borel with $B_x$ uncountable for
some $x\in S$, and let $f_n\colon X\times Y\to D$ be Borel maps
into a fixed nonempty finite discrete space.

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Given $R\notin I$, there are $A\subseteq R$ with $A\notin I$,
a colour $e$ and a compact $K\subseteq B$ having an uncountable
section over $S$ such that $f_n(z)=e$ for every $n\in A$ and $z\in K$.

## Proof

The section $B_x$ is Borel by continuity of $y\mapsto(x,y)$.
Choose a [continuous injection](uncountable-borel-contains-cantor.md)
$g\colon Y\to B_x$. Each colour class of $y\mapsto f_n(x,g(y))$
is Borel in $Y$ and hence has the
[Baire property](../glossary/analytic-and-projective-sets.md).
Apply the [perfect product theorem](halpern-lauchli-baire-rectangle.md)
with one coordinate and reservoir $R$. It gives $A,e$ and a nonempty
perfect set $P\subseteq Y$ working simultaneously.
This closed subspace of Cantor space is completely metrizable and
hence [Baire](completely-metrizable-implies-baire.md). If it were
countable it would be a countable union of nowhere dense singletons.
Thus $K=\{x\}\times g[P]$ is compact, has uncountable section at
$x$ and satisfies all the decisions. $\blacksquare$
