---
name: Convergent selections from sequentially compact witnesses
kind: general
concerns:
  properties: [weakly-compact-bounded, compact, sequentially-compact, selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.selectivelySequential
---
## Statement

Let $X$ be [weakly compact-bounded](../properties/weakly-compact-bounded.md).
If every [compact](../properties/compact.md) subspace of $X$ is
[sequentially compact](../properties/sequentially-compact.md), then
$X$ is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, take a compact set $K$ meeting
$U_n$ for infinitely many indices. At these indices choose points
in $K\cap U_n$ and at the remaining indices choose arbitrary points
in $U_n$. The subsequence in $K$ has a convergent subsequence by
hypothesis. $\blacksquare$
