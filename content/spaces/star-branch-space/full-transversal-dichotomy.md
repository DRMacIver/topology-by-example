---
value: true
status: lean
lean: TopologyByExample.Alpha.TransversalStars.full
---
Only the root needs consideration, since a set converging to an
isolated point is finite. Let $R_n$ be pairwise disjoint countably
infinite sets converging to the root. Call each star or branch a
*piece*. By the [convergence criterion](results/convergence.md),
each $R_n$ lies, apart from the root, in finitely many pieces.

*Choosing distinct pieces.* If a fixed finite union of pieces
contains all but finitely many points of $R_n$ for infinitely many
$n$, it gives the first alternative of the
[full dichotomy](../../properties/full-transversal-dichotomy.md).
Otherwise choose successively distinct indices $n_i$ and distinct
pieces $P_i$ for which $R_{n_i}\cap P_i$ is infinite. Indeed, the
pieces chosen so far leave infinitely many points of some unused
$R_n$ uncovered. One piece in its finite cover contains infinitely
many of those points.

We thin an infinite subfamily so that every piece meets at most
one of its members. There are two cases.

*Infinitely many stars.* By the
[infinite Ramsey theorem for pairs](../../theorems/infinite-homogeneous-pairs.md),
keep infinitely many of their vertices which are pairwise incomparable
or form a chain under the ancestor relation. In the incomparable case
retain $R_{n_i}\cap P_i$ at each chosen index. In the chain case
list the vertices in order of increasing length and also discard at
each vertex the child leading to the next vertex. In both cases
words retained at different indices are incomparable and have
different parents.

*Infinitely many branches.* The *cone* of a word consists of the
words extending it. Choose two of the remaining branches and take
disjoint cones around their tails, using their first disagreement.
At least one cone leaves infinitely many of the remaining branches
outside it, since a branch cannot enter both cones. Keep the chosen
branch in that cone and continue with those outside it. At every
later step take the new cones deep enough to be disjoint from all
previously selected cones. This gives infinitely many branches with
tails in pairwise disjoint cones. On each selected branch $P_i$ retain
the words of $R_{n_i}\cap P_i$ strictly beyond the vertex of its
cone. Words retained at different indices are again incomparable
and have different parents.

In either case the sets in the thinned subfamily remain infinite.
Leave every other $R_n$ unchanged. A star or branch can meet at most
one member of the thinned subfamily, so a finite union of pieces
misses some member. Thus no set converging to the root meets them
all, giving the other alternative.
$\blacksquare$
