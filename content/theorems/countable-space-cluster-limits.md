---
name: Thinning a sequence in a countable space
kind: general
concerns:
  properties: [countable, sequentially-compact]
status: lean
lean: TopologyByExample.CountableCoherentCore.exists_subsequence_converging_at_cluster_points
---
## Statement

For every sequence $(x_n)$ in a countable space there is a map
$\phi:\mathbb N\to\mathbb N$ tending to infinity such that
$(x_{\phi(n)})$ converges to each of its cluster points.

## Proof

The space is nonempty since it contains $x_0$. List its points with
repetitions. Start with all indices and at each stage consider the
next point on the list. If the sequence on the remaining indices
converges to this point, retain those indices. Otherwise pass to
an infinite subset on which the terms avoid a neighbourhood of
that point.

Choose $\phi(n)\ge n$ from the indices remaining at stage $n$.
For each point, either some neighbourhood is eventually avoided,
or the sequence at its stage converged to that point. In the second
case the final sequence converges there too since it eventually uses
only indices of that stage and $\phi(n)$ tends to infinity.
$\blacksquare$
