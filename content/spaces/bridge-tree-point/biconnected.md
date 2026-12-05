---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.Point.biconnectedSpace
---
## Proof

In the punctured fan, [a clopen set containing $p$ contains $q$ on the same leg](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
If $U$ is a clopen neighbourhood of $e$ in $H$, its trace on $\{p\}\times P$ contains
$(p,n)$ for all $n$ in some $D\in\mathcal U$. For each such $n$, its trace on
$Z\times\{n\}$ is clopen and therefore contains $r_n$.
Consequently a clopen set containing any tree vertex must contain $a_n$ for a set of indices in
$\mathcal U$. Two complementary nonempty clopen sets would select disjoint members of the
ultrafilter. This proves connectedness.

Suppose the starting space $S$ is totally disconnected. Delete the points $a_n$ for $n\in D$,
where $D\in\mathcal U$. In each bridge the surviving rows with index outside $D$ are clopen
and the complementary piece is open. In a bridge attached to a deleted vertex, $e$ is
removed as well. To distinguish a child in a particular row,
discard its row index from $D$ for the purpose of defining a map on the resulting larger subspace.
Give every initial vertex the value $q$. Read the $Z$ coordinate on the chosen row of that
copy, use the constant $q$ on every other full row, and propagate each parent's value
through the complementary piece, omitting $e$ when its parent was deleted. The assignments agree at the marked points. The enlarged
subspace is open, so continuity on the starting space and on the pieces of every bridge
gives continuity there. The chosen child has coordinate different from $q$. Among vertices of its depth
or lower, only the children in that one row of that one copy can take values different
from $q$, and the coordinate distinguishes those children. Since $Z$ is totally disconnected, a
connected subset cannot contain that child and a different vertex of at most the same depth.

To single out a surviving $a_n$ among the initial vertices, assign it the value $1$ and
assign $0$ to the other initial vertices. Give each surviving full row the value of its
marked point, and propagate the parent's value on the complementary piece. The same
continuity argument gives a map to the discrete two-point space. A connected subset with two distinct points would
therefore have to lie entirely in $S$, which embeds with its original topology. Thus the
complement of the deleted points is totally disconnected.

Every connected subset with at least two points must now contain $a_n$ for a set of indices in
$\mathcal U$. Any two such subsets meet. This applies in particular when $S$ is a singleton. $\blacksquare$
