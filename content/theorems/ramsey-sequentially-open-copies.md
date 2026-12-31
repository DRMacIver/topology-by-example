---
name: Ramsey selection on a cover by sequentially open copies
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.SequentialCopies.ramsey_iff
---
## Statement

If a nonempty space $X$ is covered by
[sequentially open copies](alpha-sequentially-open-copies.md) of $Y$,
then $X$ has the [Ramsey property](bisequential-ramsey.md) if and only
if $Y$ does.

## Proof

The property [passes to subspaces](ramsey-inducing.md). Conversely,
assume it holds in $Y$. Suppose $s_{ij}\to y_i$ as $j\to\infty$ and
$y_i\to x$ in $X$. Fix a copy $C$ containing $x$. All sufficiently
late $y_i$ lie in $C$.

Choose $n_0<n_1<\cdots$ so that $y_{n_i}\in C$ for all $i$ and
$s_{n_i n_j}\in C$ whenever $i<j$. At stage $j$ choose $n_j$ large
enough for the row limits and for the finitely many earlier rows,
each of which is eventually in $C$.

Replace entries of the selected array on and below the diagonal by
$x$. This changes only finitely many entries per row, so the new
array has the same iterated limit in $C$. Apply Ramsey selection in
$C$ and take the corresponding original indices. Only entries above
the diagonal are tested, and those entries are unchanged. $\blacksquare$
