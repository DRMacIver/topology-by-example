---
name: 'Consecutive oscillation counts'
order: 3
status: lean
lean: TopologyByExample.PengWuPowers.consecutive_counts
---
## Statement

For any unbounded $X\subseteq\omega_1$ and any $m\in\mathbb N$
there is an unbounded $A\subseteq X$ with the following property.
Arbitrarily high in $X$ one can find $b_0,\ldots,b_m$ with
$$
 o(a,b_j)=o(a,b_0)+j \qquad (0\leq j\leq m)
$$
for every $a\in A$ below all the $b_j$.

## Proof

Use the [lower traces and weights](../../../spaces/peng-wu-group/index.md)
of the walks on $\omega_1$. We recall two features of the oscillation
argument. At a suitable countable limit $\lambda$ one can extend
an initial lower trace $L(\lambda,b)$ by a nonempty final segment
on which the row and column weights are equal, or by one on which
the row weights are strictly greater. The row and column may
change within $X$ above $\lambda$, preserving the weights on
the old trace. The choices of $\lambda$ for both extension steps
and for repeating finite trace patterns contain a common closed
unbounded set. This uses coherence of the weights, which gives
only countably many restrictions to any fixed countable initial
segment, and closure under the countably many choices for bounded
patterns at each stage.

First extend to end in a strict comparison. Follow each strict
segment with an equality segment and then another strict one.
Each pair adds precisely one crossing. Retain the column after
each strict segment and the **last** row. The values for this
row on each earlier trace agree with those of the row in use
at that step. The resulting $m+1$ initial counts are consecutive.

Repeat this finite pattern on cofinal families of rows and column
tuples. To see why the differences persist, choose a cut bounding
the initial traces and the finite disagreements of the column
weights below $\lambda$. Repeat the restrictions below the cut
and the traces at arbitrarily high copies of $\lambda$. Interleave
these copies and rows, taking each new copy above all earlier rows
and each new row above all earlier columns. By trace concatenation,
for a row preceding the tuple the remaining trace is the walk from
the copied limit to that row, the same for every column. The cut
can be chosen so these remaining traces start past the initial
traces, by convergence of the lower traces at a limit. The
columns agree on the common tail. Since every initial trace ends
in a strict comparison, adjoining the tail adds the same number
of crossings to each count. $\blacksquare$
