---
value: true
status: lean
lean: TopologyByExample.AlephFans.orderable
---
## Proof

Split each level $L_{n,k}$ into two halves, each of cardinality
$\aleph_n$. Order each half as $\aleph_n$ consecutive copies of
the ordered set of integers. Every point in a half now has an
immediate predecessor and successor within that half.

Place the left halves before $r_n$ in increasing order of $k$,
then the right halves after $r_n$ in decreasing order of $k$.
Finally, place the fans in increasing order of $n$.

All points other than roots are isolated in the order topology.
An open interval containing $r_n$ contains both halves of every
sufficiently high level of its fan. Conversely, an interval with
endpoints in opposite halves of $L_{n,m}$ contains $r_n$ and
is contained in $U_{n,m}$. These two observations give exactly
the prescribed neighbourhoods. $\blacksquare$
