---
name: 'Convergence in locally Hausdorff extremally disconnected spaces'
kind: implication
hypotheses: [extremally-disconnected, locally-hausdorff]
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.seq_of_local_ed
cross_ids:
  pi-base: [T000010]
---
## Statement

Every locally Hausdorff extremally disconnected space is sequentially discrete.

## Proof

Given a convergent sequence, take an open Hausdorff neighbourhood of
its limit. This open subspace inherits extremal disconnectedness.
In a Hausdorff extremally disconnected space every convergent sequence
is eventually equal to its limit. Apply this to the tail in the neighbourhood.
$\blacksquare$
