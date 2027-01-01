---
name: Simply connected neighbourhoods give local homotopy of parallel paths
kind: implication
hypotheses: [weakly-locally-simply-connected]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.LiftedGroups.weak
---
## Statement

Every [weakly locally simply connected](../properties/weakly-locally-simply-connected.md)
space has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

At each point take the interior of a [simply connected](../properties/simply-connected.md)
neighbourhood. Parallel paths in this interior are homotopic relative to
their endpoints in the given neighbourhood, hence in the whole space.
$\blacksquare$
