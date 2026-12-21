---
name: Covering dimension at most two
status: lean
lean: TopologyByExample.SmallAntipodal.dim_two
order: 1
---
## Statement

Every finite open cover has an open shrinking of multiplicity at most three.

## Proof

Fix a finite open cover $(U_i)$ and retain a member containing $p$.
By the [subbasis](../index.md), it misses only countably many points
of $X$ and covers the remainder except possibly for a subset of
$\widehat D$ for some countable closed discrete $D\subseteq X$.
Indeed, finitely many countable closed discrete sets have countable
closed discrete union.

The space $X$ is [regular](../../antipodal-sequences/regular.md)
and [second countable](../../antipodal-sequences/second-countable.md),
hence normal. Cover the omitted original points by disjoint open
sets in $X$ subordinate to the traces of the cover, using the
[boundary avoidance argument for a countable set](../../antipodal-sequences-with-cocountable-point/dim-at-most-one.md).

Each $a_u\in\widehat D$ has a neighbourhood
$(V\cup\widehat A)\setminus K$ contained in a cover member, with
$A\subseteq D$, $A\in u$, $V$ open in $X$ containing $A$, and $K$
countable compact. To see this, take a finite intersection of
subbasic neighbourhoods. Intersect $D$ with the sets tested positively
and subtract those tested negatively to form $A$. Intersect the
corresponding open neighbourhoods in $X$, removing the negatively
tested sets, to obtain $V$. Combine all the compact exclusions into $K$.

The [continuous image](../compact.md) of the clopen set of ultrafilters
containing $D$ is $\widehat D$, so $\widehat D$ is compact.
Take finitely many such neighbourhoods covering $\widehat D$.
Their sets $A$ cover $D$ by consideration of principal ultrafilters.
Shrink them to a partition of $D$ by assigning each point to its
first set. The pieces are closed in $X$, so normality gives disjoint
open neighbourhoods of the pieces. Intersect the corresponding
sets $V$ with these neighbourhoods and replace each $A$ by its piece.
The resulting open sets are disjoint and still cover $\widehat D$,
since an ultrafilter containing a finite union contains a summand.

Collect the resulting sets by the index they refine. The retained
member and the two disjoint families give multiplicity at most three.
$\blacksquare$
