---
name: Open subsets of Peano continua are locally arc connected
kind: general
status: lean
lean: TopologyByExample.Peano.locallyArcConnectedSpace_open
references:
- source: nadler-continuum-theory
  locator: 8.24–8.25, p. 131
---
## Statement

Every open subset of a compact metrizable locally connected space is
[locally arc connected](../properties/locally-arc-connected.md).
In particular, every Peano continuum is locally arc connected.

## Proof

Compactness makes a compatible metric complete. Local connectedness
therefore gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
A locally path-connected Hausdorff space is
[locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md).
This property is inherited by
[open subspaces](open-embedding-locally-arc-connected.md). $\blacksquare$
