---
name: 'The row bounds hypothesis puts the pseudo-intersection number below the continuum'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Hypothesis.pseudoIntersectionNumber_lt_continuum
---
## Statement

Under the [row bounds hypothesis](alpha-scheduled-bounds.md), the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
satisfies $\mathfrak p<\mathfrak c$.

## Proof

First use only the row bounds principle. Fix witnesses $b,e,g$.
We estimate the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
using the fact that each function
[dominates $g_s$ eventually for only countably many $s$](alpha-scheduled-bounds.md).

*The smaller cardinals.* Take any $\aleph_1$ labels. Their
functions form an unbounded family, since an eventual bound
would dominate the functions at all these labels. This gives
$\mathfrak b\le\aleph_1$. The
[inequalities $\aleph_1\le\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
give $\mathfrak p=\mathfrak b=\aleph_1$.

*The dominating number.* A dominating family must account for
every label, since it has to dominate each $g_s$. At most
$\aleph_1$ functions could account for at most $\aleph_1$ labels,
and there are $\aleph_2$ labels. Thus $\aleph_2\le\mathfrak d$.

Now use the upper bound on the continuum. Since
[$\mathfrak d\le\mathfrak c$](bounding-dominating-splitting-numbers.md),
we have
$$
 \mathfrak p=\mathfrak b=\aleph_1
 <\aleph_2=\mathfrak d=\mathfrak c .
$$
$\blacksquare$
