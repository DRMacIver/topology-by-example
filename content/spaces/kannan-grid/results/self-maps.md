---
name: Continuous self-maps of the grid
status: lean
lean: TopologyByExample.KannanGrid.continuous_iff
order: 1
---
## Statement

The continuous self-maps of the [grid](../index.md) are the constants
and the maps preserving position in $K$ and taking the copy indexed
by $(m,n)$ to the one indexed by
$$
(km+b,kn+c),\qquad k,b,c\in\mathbb Z.
$$

## Proof

Each displayed index map respects the six identifications. It acts
continuously on each copy and hence on the quotient. Constants are
also continuous.

Conversely, consider a continuous map from $K$ into the grid. Its
projection to $K$ is
[constant or the identity](../../kannan-rajagopalan-hart/countable-endomorphisms.md).
In the first case its image lies in a
[discrete fibre](../t2.md), so the map is constant by
[connectedness](../../kannan-rajagopalan-hart/connected.md).

Suppose the projection is the identity. Off the six marked positions,
the set of positions sent to any given copy is relatively clopen,
since there the quotient is a disjoint sum. Any nonempty such set $U$
contains $+\infty$. Indeed, $U$ is open in $K$, and the
[tree propagation argument](../../kannan-rajagopalan-hart/countable-endomorphisms.md)
shows that it meets an odd tree. From an odd tree it meets, its closure
reaches a nonroot in each adjacent even tree. Relative closedness puts
these nonroots in $U$. An open set meeting an even tree meets both
odd neighbours, so $U$ meets every tree. Thus $+\infty$ lies in its
closure and belongs to $U$. This forces a single copy off the marked
positions. The unmarked positions are dense, as every neighbourhood
of a root contains children. By [Hausdorffness](../t2.md) the map
is the inclusion of that copy everywhere.

Now restrict a continuous self-map of the grid to each copy. Copies
in the same row or column share at least two distinct points, so if
one maps to a constant the other maps to the same constant. Two such
steps connect any pair of copies. Hence a nonconstant self-map takes
each copy onto a copy, preserving position. The identifications at
$r_0$ and $r_2$ force the index map to be of the form $(u(m),v(n))$.
At $r_4$ compare $(m,n)$ with $(m+n,0)$ to obtain
$$
u(m)+v(n)=u(m+n)+v(0).
$$
Taking $m=0$ gives $v(n)-v(0)=u(n)-u(0)$. Substitution shows that
$u-u(0)$ is additive, hence multiplication by an integer. This proves
the claimed form. $\blacksquare$
