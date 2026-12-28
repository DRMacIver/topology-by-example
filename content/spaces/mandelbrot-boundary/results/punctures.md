---
name: 'The same cut points as the whole set'
status: lean
lean: TopologyByExample.isPreconnected_mandelbrotBoundary_sdiff_iff
order: 11
---
## Statement

For every $p\in\mathbb C$, $B\setminus\{p\}$ is connected if and only if
$M\setminus\{p\}$ is connected.

## Proof

*From the boundary to $M$.* Each interior point other than $p$ can be joined to
$B\setminus\{p\}$ along a ray missing $p$, stopped at its first exit from the interior.
Thus a connected punctured boundary connects the whole punctured set.

*From $M$ to the boundary.* If $p\notin B$, use [connectedness](../connected.md).
If $p\in B$, the punctured $M$ is nonempty. When it is connected, the
[component count](accesses.md) gives a single landing direction. Removing that
direction from the circle leaves a connected set mapping onto $B\setminus\{p\}$. $\blacksquare$
