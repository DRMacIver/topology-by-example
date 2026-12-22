---
name: Partition spaces with prescribed singleton and nonsingleton blocks
kind: general
concerns:
  properties: [partition-topology, homogeneous, finitely-many-open-sets, second-countable, weight-at-most-c, has-isolated-point, homeomorphism-fixed-point-property, limit-point-compact, countable-extent, closed-discrete-continuum, locally-finite, locally-countable, locally-injectively-path-connected, has-countable-dispersion-set, finitely-many-orbits]
status: lean
lean: TopologyByExample.PartitionModels.repeat_blocks
---
## Statement

Let $b$ be an infinite cardinal, $s$ any cardinal and $(a_n)_{n\in\mathbb N}$
a sequence of cardinals greater than one. Suppose $s>0$ or the sequence
takes at least two values. Suppose also that the cardinals $s,b,a_0,a_1,\ldots$
have a largest member $k$. Put $d=\max(s,b)$.

There is a [partition space](../properties/partition-topology.md) of size
$k$ with $s$ singleton blocks and, for each $n$, a further $b$ blocks of
size $a_n$. It is nonhomogeneous and has infinitely many open sets.
Its properties are given by the following tests.

| Property | Necessary and sufficient condition |
|---|---|
| Second countability | $d\leq\aleph_0$ |
| Weight at most the continuum | $d\leq\mathfrak c$ |
| An isolated point | $s>0$ |
| Every homeomorphism has a fixed point | $s=1$ |
| Limit point compactness | $s<\aleph_0$ |
| Countable extent | $s\leq\aleph_0$ |
| A closed discrete set of size at least the continuum | $s\geq\mathfrak c$ |
| Local finiteness | Every $a_n$ is finite |
| Local countability | Every $a_n$ is countable |
| Local injective path connectedness | Every $a_n\geq\mathfrak c$ |
| A countable dispersion set | $b=\aleph_0$ and every $a_n$ is countable |
| Finitely many homeomorphism orbits | The sequence takes finitely many values |

## Proof

Take the indicated disjoint sets as blocks and declare all unions of
blocks open. There are $d$ blocks, each of size at most $k$. Either
there are $k$ blocks or some block has size $k$, so the union has
size $k$. The blocks form a base and every base must contain them.
Each is the least neighbourhood of each of its points, giving the
two local size tests. A nonsingleton block admits injective paths
between all distinct points exactly when it has room for an injection
of the unit interval, since every map into it is continuous.

The isolated points are precisely those in singleton blocks. A set
has no accumulation point exactly when it consists of such points.
Indeed, any point in a larger block has every other point of that
block as an accumulation point of its singleton. This gives all three
tests concerning closed discrete subsets. A dispersion set must remove
all but at most one point from each block. Thus a countable one exists
exactly when the union of all nonsingleton blocks is countable.

The [homeomorphism orbits](partition-local-paths-finite-orbits.md)
correspond to the distinct block sizes. At least two sizes occur, so
the space is nonhomogeneous. A unique singleton block forces a fixed
point, and in every other case a
[fixed-point-free permutation](partition-fixed-limit-point-compact.md)
preserving the partition exists. $\blacksquare$
