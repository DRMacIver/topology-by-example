## Isolating a point with two topologies

Suppose two topologies on the same infinite set have so few open sets in
common that every nonempty one has finite complement. Could they still
have enough open sets between them to isolate each point?

For two $T_1$ topologies, these conditions say that the topologies are
*complementary*. At each $x$ we can choose
neighbourhoods $U,V$ of $x$, one in each topology, with $U\cap V=\{x\}$. The same
topology can behave very differently when paired with itself. In the
family constructed here on the reals, any two nonempty open sets from
the same topology meet.

Watson’s Problem 1 in *Basic problems in general topology* asks for
more than $\mathfrak c$ such topologies on a set of size
$\mathfrak c$ (TBE-OP-0623). Problem 95 in *Watson’s Wishes*
asks about $2^\kappa$ or $\kappa^+$ on a set of some infinite size
$\kappa$, especially $\kappa=\mathfrak c$ (TBE-OP-2124). The construction
directed by Evgenii Pavlov gives $2^{\mathfrak c}$ on the reals,
where $\mathfrak c$ is the cardinality of the continuum. Even on the
power set of the reals the maximum is exactly the same.

## What a countable set remembers

Pick a countably infinite proper subset $D$. At most one member of the
family can make $D$ closed. Otherwise its complement would be a shared
nonempty open set missing infinitely many points.

For every other topology choose a point $x$ outside $D$ in its closure.
Record the point and the traces on $D$ of its neighbourhoods. If two
records agreed, the two neighbourhoods isolating $x$ would have disjoint
traces. But both traces would occur in the first topology, where every
pair of neighbourhoods of $x$ meets $D$ in common.

The trace collection has at most $2^{\mathfrak c}$ possibilities. This
is where the bound on the size of the family comes from. Even if we
enlarge the underlying set to $2^{\mathfrak c}$ points, the number of
possible records stays within this bound.

## Using every countable set

For the construction we reverse the perspective. For each countably
infinite $D$ we label a whole block of points with $D$. At some of
those points an open set has to be large on $D$, in the precise sense
of belonging to a prescribed ultrafilter. The other topology forces
a nonempty open set to include some of these points. So no common
nonempty open set can miss $D$.

How do we isolate a point when all those requirements apply?
Start with the point, add the members of its label, and keep repeating
this operation. The resulting set is countable. Only countably many
ultrafilters on each side have to be dealt with there. Choosing weak
$P$-points lets us find a single set that belongs to every ultrafilter
on one side and whose complement belongs to every one on the other.
The paper explains how to finish the two neighbourhoods outside this
countable set and why they meet only at the chosen point.

Steprāns and Watson’s question about an infinite family of pairwise
$T_1$-complementary Hausdorff topologies, Problem 1(2) in *Basic problems
in general topology* (TBE-OP-1048), asks for a different kind of separation.
Each topology would have to separate its own pairs of points as well.
