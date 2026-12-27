---
name: Moore spaces from finite matrices with high crossings and isolation up to $\aleph_1$ on $\aleph_2$ labels
family: moore-graphs
hypothesis: [aleph-two, high-crossings, small-isolation, inseparable-sides]
requires: [square-omega-one]
order: 4
witness:
  V: TopologyByExample.DowkerAlephTwo.Omega2
  A: TopologyByExample.MooreGraphs.Walks.chosen required_pos_square_2d_omega_2d_one
witness_proofs:
  aleph-two: TopologyByExample.MooreGraphs.Walks.cardinality
  high-crossings: TopologyByExample.MooreGraphs.Walks.high required_pos_square_2d_omega_2d_one
  small-isolation: TopologyByExample.MooreGraphs.Walks.small required_pos_square_2d_omega_2d_one
  inseparable-sides: TopologyByExample.MooreGraphs.Walks.sides required_pos_square_2d_omega_2d_one
example: 'one edge on each increasing pair of ordinals below $\omega_2$ at the level given by the discrepancy of their walk lengths'
example_name: the walk graph
construction: base
lean:
  module: TopologyByExample.Spaces.MooreGraphExamples
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorem 3 and the remark following it, pp. 4–5'
    note: 'The walk graph uses a single edge at the discrepancy bound. The cited construction instead uses a triangular set of pairs below a walk length.'
forms:
  subject: a Moore space from finite matrices with high crossings and isolation up to $\aleph_1$ on $\aleph_2$ labels
---
## Definition

Use [finite matrices](../../families/moore-graphs/index.md) on
$\aleph_2$ labels with high crossings above $\aleph_1$ and two
inseparable sides. Require that cutoffs isolate each set of at most
$\aleph_1$ labels.

For example, choose a [square sequence](../../axioms/square-omega-one.md)
on $\omega_2$. The [walk graph](../../theorems/moore-graph-walk-example.md)
uses one isolated edge for each increasing pair $\alpha<\beta$.
Its level at both ends is the largest absolute difference between
the lengths of the [walks](../../theorems/moore-graph-walk-coherence.md) from $\alpha$ and $\beta$ to a common
ordinal $\xi\le\alpha$.

## Description

Every [subspace of size at most $\aleph_1$ is metrizable](../../families/moore-graphs/results/small-subspaces.md).
The closed discrete set of vertices has
[no separated subset of size $\aleph_2$](../../families/moore-graphs/results/high-crossings.md).
These spaces are [pseudonormal](../../families/moore-graphs/values/pseudonormal.md),
[not normal](../../families/moore-graphs/values/not-normal.md)
and [not countably paracompact](../../families/moore-graphs/values/not-countably-paracompact.md).
