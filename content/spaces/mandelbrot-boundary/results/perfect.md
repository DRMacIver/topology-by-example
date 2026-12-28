---
name: 'Absence of isolated parameters'
status: lean
lean: TopologyByExample.perfect_frontier_mandelbrotSet
order: 1
---
## Statement

$B$ is closed and has no isolated points.

## Proof

Every boundary is closed. The endpoints $-2$ and $1/4$ of the
[real trace](../../mandelbrot-set/results/real-trace.md) both lie on $B$, since they
are approached along the real axis from outside $M$. An isolated point would give a
proper nonempty clopen singleton, contradicting [connectedness](../connected.md). $\blacksquare$
