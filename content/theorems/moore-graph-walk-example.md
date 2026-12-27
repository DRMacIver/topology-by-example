---
name: 'A Moore space with metrizable small subspaces and no large separated vertex set'
kind: general
concerns:
  properties: [moore-space, pseudonormal, normal, countably-paracompact, collectionwise-hausdorff, metrizable]
axioms: [square-omega-one]
status: lean
lean: TopologyByExample.MooreGraphs.Walks.example_of_square
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorem 3 and the remark following it, pp. 4–5'
    note: 'The construction there uses triangular sets of level pairs from walk lengths. Here one edge at the discrepancy bound suffices.'
---
## Statement

Assume [square](../axioms/square-omega-one.md). There is a
pseudonormal Moore space of size $\aleph_2$ with the following
properties.

* Every closed discrete set of size at most $\aleph_1$ has
  a disjoint expansion, and every subspace of size at most
  $\aleph_1$ is metrizable.
* The space is neither collectionwise Hausdorff nor metrizable.
  It is neither normal nor countably paracompact.
* Some closed discrete set $D$ of size $\aleph_2$ has no
  subset of size $\aleph_2$ admitting a disjoint expansion.

## Proof

Take the [walk graph](moore-graph-walk-isolation.md) on
$\omega_2$. It is a [Moore space](../families/moore-graphs/values/moore-space.md)
of [size $\aleph_2$](../families/moore-graphs/results/cardinality.md).
[Isolation up to $\aleph_1$](moore-graph-walk-isolation.md)
gives [pseudonormality](../families/moore-graphs/values/pseudonormal.md),
[disjoint expansions](../families/moore-graphs/results/isolation.md)
and [metrizability of the small subspaces](../families/moore-graphs/results/small-subspaces.md).

Take $D$ to consist of the vertices, a
[closed](../families/moore-graphs/results/vertices.md)
[discrete](../families/moore-graphs/results/discrete-vertices.md)
set of size $\aleph_2$. The [high crossings](moore-graph-walk-crossings.md)
[bound the size of separated subsets](../families/moore-graphs/results/high-crossings.md)
by $\aleph_1$. Thus the space is not collectionwise Hausdorff,
and hence [not metrizable](../families/moore-graphs/results/collectionwise-hausdorff.md).
The crossings also give [inseparable sides](../families/moore-graphs/results/crossings-sides.md),
so the space is [not normal](../families/moore-graphs/values/not-normal.md)
and [not countably paracompact](../families/moore-graphs/values/not-countably-paracompact.md). $\blacksquare$
