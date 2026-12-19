---
name: Countable support from accumulation of matchings
kind: general
concerns:
  properties: [t2, gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.MatchingsAccumulate.countable_support
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md), let every neighbourhood
of $p\in X$ have countable complement, and let
$D\subseteq X\setminus\{p\}$ be dense. A matching in $D$ consists of ordered pairs
$(x_i,y_i)$ with $x_i\ne y_i$, all first coordinates distinct and all
second coordinates distinct. Suppose each uncountable matching has
an accumulation point $(a,b)$ in $X^2$ with $a\ne b$.

For every continuous map $f$ from the deleted square
$\{(x,y)\in X^2:x\ne y\}$ to a Hausdorff space $Y$ with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md),
there is a countable $E\subseteq X$ such that any two rows indexed
outside $E$ agree on their common domain, and likewise for columns.

## Proof

Write the diagonal of $Y$ as $\bigcap_n G_n$ with $G_n$ open.
In any row $x\ne p$ the value is $f(x,p)$ except at countably many
columns. Indeed for each $n$ the pair $(f(x,y),f(x,p))$ belongs
to $G_n$ for $y$ in a neighbourhood of $p$. The same applies to
columns.

The deleted square is open because $X$ is Hausdorff.
Fill the diagonal arbitrarily. Apply the
[exceptional columns lemma](matching-exceptional-columns.md) to
the inclusion of $D$ in $X$, taking $f(x,p)$ as the ordinary value
of row $x$. We obtain a countable $T\subseteq D$ such that
$f(x,y)=f(x,p)$ for distinct $x,y\in D$ with $y\notin T$. Holding
such a $y$ fixed, extend the equality by density to all
$x\notin\{p,y\}$. The equalizer is closed in this common domain
because $Y$ is Hausdorff.

If possible, add one point $k\in D\setminus T$ to the list of
columns to test. Discard row $p$, the rows indexed by tested columns
and all exceptional rows in those columns. The remaining rows agree
in the tested columns. If $k$ exists they agree also in column $p$,
by comparison with column $k$. Thus they agree on $D$ wherever both
are defined. By continuity and density this holds throughout the common
domain, which is open. Repeat with coordinates reversed and take the
union of the two countable discarded sets. $\blacksquare$
