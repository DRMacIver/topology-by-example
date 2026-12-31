---
value: true
status: lean
lean: TopologyByExample.DistinctStarFan.group
---
*Invariant stars.* Each ray is connected, and the centre lies in
its closure since compact subsets of the sum of rays have heights
bounded away from zero. Thus
[adjoining the centre preserves connectedness](../../theorems/preconnected-between-closure.md).
The resulting sets share the centre, so each star is connected.
Every nonempty connected subset projects to a singleton, since each
grid point is [clopen](../../theorems/preconnected-subset-clopen.md)
in $B$ and the two remaining points form a discrete subspace.
Thus the stars are precisely the nontrivial connected components.
Each $D_k$ has at least the cardinality of $D_0=\mathbb R$, so
$|S_k|=|D_k|$. These cardinalities strictly increase by Cantor's
theorem.

*The two fixed points.* Every homeomorphism therefore preserves each star. It also fixes the vertex. Indeed, a sequence with one point in each successive star
of a fixed spine tends to the vertex, and its image meets the same stars in the same order, so it also tends to the
vertex. It does not converge to infinity, since some
[neighbourhood of infinity](../opc-sequential-fan/index.md) omits the whole
spine. So the vertex is fixed, and then infinity is fixed as well.

*Finitely many tests.* Consider a
[compact-open test](../../properties/compact-open-homeo-group.md).
Suppose $g(f(K))\subseteq U$ for $K$ compact and $U$ open.
The set
$$
\pi[K]\cap\pi[X\setminus U]
$$
is an intersection of compact subsets of the [KC space $B$](../opc-sequential-fan/kc-space.md),
since $X$ is [compact](compact.md). It is compact and contains neither
retained point, so it consists of [finitely many](../../theorems/discrete-compact-implies-finite.md) isolated indices.
Outside their stars the test holds for every pair of homeomorphisms.

In each exceptional star $S$, put $L=K\cap S$. The
[compact](compact.md) [Hausdorff](kc-space.md) star is
[normal](../../theorems/compact-t2-implies-normal.md).
Since $f[L]$ is compact and hence closed in $S$,
[choose an open set](../../properties/normal.md) $V$ of $S$
containing $f[L]$ with closure in $S$ inside $g^{-1}(U)$. Then
$f'[L]\subseteq V$ and $g'[\overline V]\subseteq U$ are compact-open conditions on homeomorphisms $f'$ and $g'$, satisfied by $f$
and $g$, since $S$ is clopen. They imply $g'(f'(L))\subseteq U$. Taking them together for the finitely many stars
proves continuity of composition. Finally
[inversion is continuous](../../theorems/compact-kc-homeomorphism-inversion.md)
by [the KC property](kc-space.md) and compactness. $\blacksquare$
