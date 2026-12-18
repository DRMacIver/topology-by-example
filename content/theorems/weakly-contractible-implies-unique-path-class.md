---
name: 'The first two spheres and path classes'
kind: implication
hypotheses: [weakly-contractible]
conclusion: unique-path-class
status: lean
lean: TopologyByExample.LocalHomotopy.unique_paths
cross_ids:
  pi-base: [T000890]
---
## Statement

In a weakly contractible space any two points are joined by a unique homotopy class of paths relative to their endpoints.

## Proof

Map the two points of the zero-sphere to any prescribed pair of
points. A homotopy to a constant map gives paths from both points
to a common endpoint.

A loop factors through the circle by identifying the endpoints of
the interval. The resulting map from the one-sphere is nullhomotopic.
As in the [neighbourhood contraction argument](semilocally-contractible-implies-semilocally-simply-connected.md),
the path traced by the base point can be cancelled, so the loop
contracts relative to its endpoints. Thus the space is simply connected.
$\blacksquare$
