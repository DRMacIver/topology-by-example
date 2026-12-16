---
name: 'Ultraparacompact metrizable spaces are linearly orderable'
kind: implication
hypotheses: [ultraparacompact, metrizable]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.OrderedPartition.orderable
cross_ids:
  pi-base: [T000462]
---
## Statement

Every ultraparacompact metrizable space is linearly orderable.

## Proof

Any nonempty set can be ordered discretely with a first and last
element. For an infinite set, take one copy of the integers for each
element, ordered in blocks according to a well-order of the set.
Prepend a copy of $\mathbb N$ and append a copy of its reverse. The
cardinality is unchanged, and each element other than the first has
an immediate predecessor, each other than the last an immediate
successor. A bijection allows us to prescribe the two endpoints.

Fix a compatible metric and start with the whole nonempty space as
one cell. Mark two points in it as first and last, distinct unless it
is a singleton. At level $n$ split each cell into disjoint open
children of diameter at most $2^{-n}$, separating the marked points
when distinct. This uses ultraparacompactness applied to small balls
intersected, when the points are distinct, with the complements of
their singletons. Restrict the resulting refinement to the cell,
discarding empty intersections. Order the children
discretely with the cells of the marked points first and last. Pass
each mark to the corresponding child and complete the marking of
each child as before.

Order the points by the first split distinguishing them. This gives
a linear order since the partitions refine each other and diameters
tend to zero. Every cell is convex, with first and last points given
by its marks. Strict rays are open in the original topology since
any two distinct points lie in different open cells at some level.

Conversely each cell is open in the order topology, by induction.
Inside the parent, cut just after the last point of the preceding
child and just before the first point of the following child,
omitting the corresponding cut at either end. Since the cells form a
base, the two topologies agree. The empty space is immediate.
$\blacksquare$
