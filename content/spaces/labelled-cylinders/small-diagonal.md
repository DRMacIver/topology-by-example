---
value: true
status: lean
lean: TopologyByExample.LabelledCylinders.smallDiagonal
---
Let $S$ be an uncountable set of pairs of distinct points of $X$.
We thin $S$ so that each point has a basic neighbourhood whose square
contains only countably many remaining pairs.

*Bounding the splitting coordinates.* Write $B_n(x)$ for the enlarged
cylinder of length $n$ at a word and the enlarged tail of cutoff $n$
at an added point. For each $(x,y)\in S$, choose $n$ large enough
that $y\notin B_n(x)$ and no enlarged cylinder of length $n$ contains
both points. Indeed the $B_n(x)$ form a neighbourhood base in the
[Hausdorff space](t2.md) $X$. At a word $x$ the only enlarged cylinder
of length $n$ containing $x$ is $B_n(x)$. An added point belongs to
none once $n$ exceeds its splitting coordinate.

Retain an uncountable subfamily for which the same $n$ works.
A word, or an added point splitting at $k\ge n$, has an enlarged
cylinder of length $n$ as a neighbourhood. Its square misses the family.

*The remaining coordinates.* Handle each $k<n$ in turn. If some enlarged
cylinder of length $k+1$ contains uncountably many first components,
counted with their pairs, retain just these pairs. For every row $r$
splitting at $k$ a sufficiently late tail misses that cylinder, so
the enlarged tail has square missing the remaining pairs.

Otherwise consider $p_r$ splitting at $k$. Its neighbourhood $B_0(p_r)$,
apart from $p_r$ itself, lies in the union of the countably many enlarged
cylinders of length $k+1$ about its centres. Indeed a point in $B_0(p_r)$
other than $p_r$ leaves the nested sequence of enlarged tails at some
step. At that step it lies in the [enlarged cell that was removed](cech-complete.md).
Thus only countably many pairs have first component in $B_0(p_r)$
different from $p_r$. The square of $B_n(p_r)$ also excludes pairs
starting at $p_r$, by the choice of $n$.

These finitely many steps leave an uncountable family. The resulting
basic neighbourhoods form a [point-countable cover](point-countable-base.md).
The [thinning lemma](../../theorems/point-countable-diagonal-thinning.md)
now gives an uncountable subfamily whose closure misses the diagonal.
$\blacksquare$
