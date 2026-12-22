---
value: false
status: lean
lean: TopologyByExample.ClosureSequences.arithmetic_not_collectionwise
lean_proof: TopologyByExample.ClosureSequences.arithmetic_not_collectionwise TopologyByExample.golombModuli
---
Let $D=\{1!,2!,3!,\ldots\}$. The closure of every nonempty open set
contains all sufficiently large factorials. Indeed, the set contains a
basic progression, and [the closure of that progression contains every
multiple of its modulus](results/multiples-in-closure.md).

Each point has an open neighbourhood disjoint from some nonempty open set
by the Hausdorff property. This neighbourhood misses the closure of that
open set, so it meets $D$ in only finitely many points. Removing those
points other than the given point shows that $D$ is closed and discrete.

Now any open neighbourhood of $1!$ has some other member of $D$ in its
closure, so it meets every neighbourhood of that member. Thus the points
of $D$ cannot have pairwise disjoint open neighbourhoods. $\blacksquare$
