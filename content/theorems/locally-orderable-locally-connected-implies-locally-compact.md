---
name: 'Locally connected locally orderable spaces are locally compact'
kind: implication
hypotheses: [locally-orderable, locally-connected]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LocallyOrderableSpace.localCompact
cross_ids:
  pi-base: [T000754]
---
## Statement

Every locally connected locally orderable space is locally compact.

## Proof

Choose a connected open neighbourhood $V$ of the given point inside
the intersection of a prescribed neighbourhood and an orderable neighbourhood. As a subspace of a generalized ordered space, $V$ is itself
generalized ordered. Connectedness makes its topology the order topology.
A connected ordered space has compact closed bounded intervals, since a
gap in the order would disconnect it. These intervals supply compact
neighbourhoods, using the point itself as an endpoint if it is an
extreme point. Since $V$ is open, these are neighbourhoods in the
ambient space too.
$\blacksquare$
