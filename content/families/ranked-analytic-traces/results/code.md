---
name: 'Spacing of the branches'
order: 1
status: lean
lean: TopologyByExample.RankedTrace.code_profile
---
## Statement

The map $e$ is a closed embedding. If $a,b$ first differ in their
prefix indicators at $n$, then
$$
  q_n/2\le |e(a)-e(b)|\le 2q_n.
$$

## Proof

Each indicator is continuous since its defining cylinder is clopen.
The inequalities $0<q_{n+1}\le q_n/4$ give uniform convergence.
Two different branches are distinguished by some finite prefix,
so a first differing indicator exists. At that index the contribution
to the difference is $\pm q_n$ and the absolute tail is bounded by
$2q_{n+1}\le q_n/2$. This gives the estimates and injectivity.
The domain is compact and the line is Hausdorff. $\blacksquare$
