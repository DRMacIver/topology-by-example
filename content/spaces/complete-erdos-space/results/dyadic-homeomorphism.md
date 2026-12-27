---
name: A change of coordinates with norm control
status: lean
lean: TopologyByExample.CompleteErdos.norm_dyadicHomeomorph
---
## Statement

There is a homeomorphism $h\colon E_c\to E_d$ between the reciprocal and
dyadic presentations of complete Erdős space such that
$$\lVert x\rVert_2\leqslant\lVert h(x)\rVert_2\leqslant 2\lVert x\rVert_2.$$
In particular, $h$ takes zero to zero.

## Proof

Simply rounding each positive coordinate up to a power of two would lose
information. Instead, encode the positions at which each value occurs.

For $d=1,2,\ldots$ list the positions of $1/d$ in $x$. This is a finite set
since $x$ is square summable. At step $d$ number the positions still available
in increasing order, starting at zero, and record the finite set $A_d$ of
numbers assigned to positions of $1/d$. Remove those positions before the
next step. Conversely, given any such family of finite sets, the same numbering
recovers the original positions. Give all unused positions the value zero.

For each power of two $p$ fix a bijection
$$\{p,\ldots,2p-1\}\times\mathbb N\longrightarrow\mathbb N.$$
Combine the pairs $(d,i)$ with $p\le d<2p$ and $i\in A_d$ into a single finite
set using this bijection. Decode the resulting sets as above, now using only
the values $1/p$. The process is reversible. Writing $p(d)$ for the greatest
power of two at most $d$, the squared norms before and after are
$$\sum_d\frac{|A_d|}{d^2}
\qquad\text{and}\qquad
\sum_d\frac{|A_d|}{p(d)^2}.$$
The second summand lies between the first and four times the first at every
index. Thus both sums converge together and the stated bounds hold.

For continuity, norm convergence implies eventual agreement of the positions
of each fixed positive value, since that value is isolated in the alphabet
and the norm bounds each coordinate difference. Hence each fixed finite set
in the encoding eventually stabilises. This passes in either direction through
the bijections, which group only finitely many sets at a time. The decoded
positions of each fixed positive value therefore stabilise as well.

In a norm-convergent sequence the tails of the corresponding sums above
are uniformly small beyond some index. Indeed, the totals converge and each
finite initial sum stabilises, so it suffices to control the limit and finitely
many early terms. The factor-four bounds transfer this control to the other
sum. The parts decoded from a fixed initial segment of whole groups eventually
agree, and the remaining parts have uniformly small norm. The triangle
inequality now gives norm convergence in the other presentation. This proves
continuity in both directions. $\blacksquare$
