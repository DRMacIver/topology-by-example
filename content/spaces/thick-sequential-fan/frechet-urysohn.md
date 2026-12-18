---
value: true
status: lean
lean: TopologyByExample.ThickFan.spines_frechet
---
Let $y\in\overline S$. If $y\in S$ take the constant sequence.
Otherwise $y$ cannot be isolated. If $y=x_n$, each tail of the
$n$th row together with its limit is an open neighbourhood of $y$.
Thus $S$ contains a subsequence of $(d_{n,m})_m$ converging to $y$.

Suppose $y=p$. If $S$ contains isolated points on infinitely many
rows, choose one on each such row in increasing order of row index.
These points converge to $p$. Otherwise $S$ meets the isolated points
of only finitely many rows. If it also contained just finitely many
limits on each spine, deleting those finitely many rows and all limits
in $S$ would leave an open neighbourhood of $p$ missing $S$.
Hence some spine has a subsequence in $S$, and this subsequence
converges to $p$. $\blacksquare$
