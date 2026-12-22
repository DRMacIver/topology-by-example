---
name: 'Spaces locally modelled on the half-line are locally orderable'
kind: implication
hypotheses: [locally-half-line]
conclusion: locally-orderable
status: lean
lean: TopologyByExample.LocallyOrderableSpace.halfLine
cross_ids:
  pi-base: [T000760]
---
## Statement

Every space locally modelled on the Euclidean half-line is locally orderable.

## Proof

Shrink the chart around the image of the point to an open interval
or, at zero, a set $[0,b)$ with $b>0$. Its subspace topology is the
order topology, so the chart transports a compatible order to a
neighbourhood of the original point.
$\blacksquare$
