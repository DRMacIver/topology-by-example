---
name: 'Closed $G_\delta$ sets inside countable closures'
kind: general
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp0080.exists_isClosed_isGδ_subset_closure_countable
concerns:
  properties: [compact, t2, countable-tightness]
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md). Some nonempty
closed $G_\delta$ subset of $X$ is contained in the closure of a countable set.

## Proof

Suppose otherwise. Choose points $x_\alpha$ and decreasing nonempty
closed $G_\delta$ sets $H_\alpha$ for $\alpha<\omega_1$. At stage $\alpha$,
the intersection of the earlier sets is nonempty by compactness and
is still a closed $G_\delta$. It therefore contains a point $x_\alpha$
outside the closure of $\{x_\beta:\beta<\alpha\}$. Intersect it with a
closed $G_\delta$ neighbourhood of this point missing that closure to
obtain $H_\alpha$. Such a neighbourhood is obtained by separating the
point and the closure by a continuous real function.

By compactness some point lies in the closure of every tail of the
sequence. Countable tightness puts it in the closure of a countable
subset of the range, whose chosen indices are bounded below $\omega_1$.
For $\alpha$ beyond this bound the point belongs both to $H_\alpha$
and to the closure of the preceding points, a contradiction. $\blacksquare$
