---
name: 'Locally connected generalized ordered spaces are weakly locally compact'
kind: implication
hypotheses: [go-space, locally-connected]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.LocallyOrderableSpace.weak
cross_ids:
  pi-base: [T000203]
---
## Statement

Every locally connected generalized ordered space is weakly locally compact.

## Proof

Choose a connected open neighbourhood $V$ of the given point inside
the space. As a subspace of a generalized ordered space, $V$ is itself
generalized ordered. Connectedness makes its topology the order topology.
A connected ordered space has compact closed bounded intervals, since a
gap in the order would disconnect it. These intervals supply compact
neighbourhoods, using the point itself as an endpoint if it is an
extreme point. Since $V$ is open, these are neighbourhoods in the
ambient space too.
$\blacksquare$
