---
name: 'A bipartite pseudonormal Moore space with unseparated vertices'
kind: general
concerns:
  properties: [pseudonormal, normal, countably-paracompact, moore-space, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Coherent.stationary_example
---
## Statement

There is a [bipartite graph](../families/moore-graphs/index.md)
whose space has cardinality $\aleph_1$ and is a pseudonormal
Moore space, neither normal nor countably paracompact.
Its vertices form a closed discrete set of size $\aleph_1$
with no disjoint expansion.

## Proof

[Split](../families/moore-graphs/results/splitting.md)
the [coherent graph](moore-graph-coherent.md).
The two copies of $\omega_1$ give a bipartition. The
[cardinality formula](../families/moore-graphs/results/cardinality.md)
gives size $\aleph_1$. The space is a
[Moore space](../families/moore-graphs/values/moore-space.md)
and is [pseudonormal](../families/moore-graphs/values/pseudonormal.md)
because [countable isolation](moore-graph-coherent-isolation.md)
[persists under splitting](../families/moore-graphs/results/split-isolation.md).

The high crossings give [inseparable sides](../families/moore-graphs/results/split-crossings.md).
Hence the space is [not normal](../families/moore-graphs/values/not-normal.md)
and [not countably paracompact](../families/moore-graphs/values/not-countably-paracompact.md).
The [closed](../families/moore-graphs/results/vertices.md)
[discrete](../families/moore-graphs/results/discrete-vertices.md)
set of vertices has size $\aleph_1$ and a disjoint expansion
would separate the sides. $\blacksquare$
