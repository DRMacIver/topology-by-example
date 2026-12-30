---
value: false
status: lean
lean: TopologyByExample.LineBridges.BridgedEarring.not_semiregular
---
## Proof

Any [regular open set](../../properties/semiregular.md) $U$
containing both marks $p_n,p_{n+1}$ contains their bridge
$b_n$. In fact, $b_n$ is in the closure of $U$, and a short
[bridge neighbourhood](index.md) minus $b_n$ lies in $U$.
Thus $b_n$ is in the interior of the closure of $U$.

The old earring is an open neighbourhood of $o$. Suppose
it contains a regular open neighbourhood $U$ of $o$ in the
enlarged space. Its complement within the old earring is
compact and misses $o$, so meets only finitely many of the
lines $z_m(\mathbb R)$. Choose a request $d_k$ on a line
of index above all those finitely many indices. Since that
line has index at most $k$, the line of index $k+2$ also lies
in $U$. Now $p_{2k},p_{2k+1}\in U$ but $b_{2k}\notin U$,
a contradiction. $\blacksquare$
