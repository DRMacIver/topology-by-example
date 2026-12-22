---
name: Partition spaces with infinitely many blocks of equal size
kind: general
concerns:
  properties: [partition-topology, homogeneous, t0, finitely-many-open-sets, second-countable, weight-at-most-c, has-isolated-point, homeomorphism-fixed-point-property, limit-point-compact, countable-extent, closed-discrete-continuum, locally-finite, locally-countable, locally-injectively-path-connected, has-countable-dispersion-set, finitely-many-orbits]
status: lean
lean: TopologyByExample.PartitionModels.uniform_blocks
---
## Statement

For an infinite cardinal $d$ and a nonzero cardinal $a$ there is a
[partition space](../properties/partition-topology.md) with $d$ blocks
of size $a$. It has cardinality $\max(d,a)$, infinitely many open sets
and just one homeomorphism orbit. It admits a fixed-point-free
homeomorphism. It is second countable exactly when $d$ is countable, and
has weight at most $\mathfrak c$ exactly when $d\leq\mathfrak c$. It is
locally finite or locally countable exactly when $a$ is finite or
countable, respectively.

If $a=1$ the space is discrete, so it is locally injectively path
connected and the empty set is a countable dispersion set. It fails to
be limit point compact, has countable extent exactly when $d$ is
countable, and contains a closed discrete set of size at least
$\mathfrak c$ exactly when $d\geq\mathfrak c$.

If $a>1$ the space fails to be $T_0$ and has no isolated points.
It is limit point compact, has countable extent and contains no
closed discrete set of size at least $\mathfrak c$. It is locally injectively path connected
exactly when $a\geq\mathfrak c$, and has a countable dispersion set
exactly when both $a$ and $d$ are countable.

## Proof

Use the fibres of the first projection from a product of sets of
sizes $d$ and $a$ as the blocks. The permutations of each factor
act transitively together, and interchanging two equipotent halves
of the first factor moves every point. The blocks form the least
base under inclusion. For singleton blocks the assertions follow
from discreteness. Otherwise every block is an indiscrete set with
at least two points, and the arguments for
[blocks of varying sizes](partition-mixed-blocks.md) apply directly.
$\blacksquare$
