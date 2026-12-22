---
name: Dimension of a cocountable coarsening at several points
kind: general
concerns:
  properties: [regular, t1, finite-dimensional, dim-at-most-one]
status: lean
lean: TopologyByExample.MarkedCoarsening.coveringDimLe_iff
---
## Statement

Let $X$ be a [regular](../properties/regular.md) $T_1$ space in which
every nonempty open set is uncountable. For $\varnothing\ne A\subseteq X$,
let $X[A]$ retain precisely the old open sets which miss $A$ or have
countable complement. For every integer $n\ge 0$,
$$\dim X[A]\le n \quad\Longleftrightarrow\quad |A|\le n.$$
Here [covering dimension](../properties/finite-dimensional.md) is defined
by the multiplicities of finite open refinements.

## Proof

*At most $n$ marks suffice.* Retain one member of a finite open cover
per mark. This leaves at most countably many points uncovered, since at
least one retained member is cocountable. Remove the finite closed set
$A$ from the original cover members, obtaining old open sets covering the
remainder. In $X$ these admit a [pairwise disjoint open refinement on the
remainder](regular-disjoint-open-refinement-countable-subset.md).
All these new open sets avoid $A$, so they are open in $X[A]$. Combined
with the retained members they give multiplicity at most $n+1$.

*More than $n$ marks force higher dimension.* Choose $n+1$ distinct marks
and one further point. For each of these $n+2$ points take the complement of
all the others in the list. These cofinite open sets cover $X[A]$. In any
open refinement choose a member through each distinguished point. The
chosen members are distinct, since no original member contains two points
of the list. Those through the $n+1$ marks are cocountable. Their intersection
therefore meets the remaining member, which is uncountable. This gives
multiplicity at least $n+2$. $\blacksquare$
