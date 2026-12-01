---
name: Peano continua are arc connected
kind: general
status: lean
lean: TopologyByExample.Peano.arcConnectedSpace
references:
- source: nadler-continuum-theory
  locator: 8.23, pp. 130–131
---
## Statement

Every compact connected metrizable locally connected space is
[arc connected](../properties/arc-connected.md).

## Proof

The empty case is vacuous. In the nonempty case, a compatible metric
is complete by compactness. Thus local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Path components are open and closed, so connectedness makes the space
path connected. Every path between distinct points in a Hausdorff space
[contains an arc with the same endpoints](hausdorff-path-connected-implies-arc-connected.md).
$\blacksquare$
