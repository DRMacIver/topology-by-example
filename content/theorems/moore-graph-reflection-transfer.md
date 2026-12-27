---
name: 'Transferring a failure of collectionwise Hausdorff reflection to a graph'
kind: general
concerns:
  properties: [first-countable, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.exists_graph
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorems 1 and 2, pp. 2–4'
    note: 'The finite matrices transfer the separation problem. The small subspace conclusion uses the graph metrization criterion.'
---
## Statement

Let $\kappa$ be infinite. Suppose a first countable space
fails to be collectionwise Hausdorff although each of its
closed discrete subsets of size at most $\kappa$ has a
[disjoint expansion](../families/moore-graphs/results/expansions.md).

Then there is a [graph space](../families/moore-graphs/index.md)
with the same two properties, all of whose subspaces of size
at most $\kappa$ are metrizable, although the space itself
is nonmetrizable.

## Proof

Let $D$ be a closed discrete set without a disjoint expansion.
Every subset of $D$ is closed and discrete, so all countable
subsets have disjoint expansions. Take
[trimmed local bases](moore-graph-trimming.md) at $D$ and
[record their intersections](moore-graph-recording.md).
No cutoff separates all vertices, but a cutoff separates each
set of at most $\kappa$ labels.

The graph space is therefore
[not collectionwise Hausdorff](../families/moore-graphs/values/not-collectionwise-hausdorff.md)
and hence not [metrizable](../families/moore-graphs/results/metrizability.md).
The two conclusions at size at most $\kappa$ follow from the
[small expansion](../families/moore-graphs/results/small-expansions.md)
and [small subspace](../families/moore-graphs/results/small-subspaces.md)
criteria. $\blacksquare$
