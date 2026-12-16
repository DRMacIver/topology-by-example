---
name: Peano continua are arc connected
kind: general
status: lean
lean: TopologyByExample.Peano.injectivelyPathConnectedSpace
references:
- source: nadler-continuum-theory
  locator: 8.23, pp. 130–131
---
## Statement

Every compact connected metrizable locally connected space is
[arc connected](../properties/arc-connected.md).

## Proof

If $X$ is empty, the conclusion holds vacuously. Suppose $X$ is nonempty and
choose a compatible metric on $X$. Because $X$ is compact, this metric is
complete, so local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).

In a locally path connected space, every path component is open, and hence
clopen (as the complement of the union of the remaining path components). Since
$X$ is connected and nonempty, it has a single path component and is therefore
[path connected](../properties/path-connected.md). As $X$ is metrizable, it is
Hausdorff, and
[every path-connected Hausdorff space is arc connected](hausdorff-path-connected-implies-arc-connected.md).
$\blacksquare$
