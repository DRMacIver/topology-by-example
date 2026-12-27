---
name: Open subspaces of quasi-regular spaces
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_openEmbedding
---
## Statement

An open subspace of a [quasi-regular](../properties/quasi-regular.md) space is quasi-regular.

## Proof

A nonempty open set in the subspace is open in the ambient space as well.
Choose a nonempty open set whose ambient closure lies inside it.
The subspace closure lies inside the same open set. $\blacksquare$
