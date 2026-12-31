---
name: 'Closed converging sequences in weak Hausdorff spaces'
kind: general
concerns:
  properties: [weak-hausdorff, unique-sequential-limits]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.of_weak
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Whenever $x_n\to x$ in $X$, the set $\{x\}\cup\{x_n:n\in\mathbb N\}$
is closed.

## Proof

Map the [one-point compactification](../operators/one-point-compactification.md)
of the discrete natural numbers to $X$, sending $n$ to $x_n$ and
$\infty$ to $x$. Convergence makes this map continuous. The domain
is compact Hausdorff, so its image is closed. $\blacksquare$
