---
name: 'Hereditary paracompactness and realcompactness'
kind: implication
hypotheses: [hereditarily-paracompact, t2, below-measurable]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.PiReal4.para_real
cross_ids:
  pi-base: [T000743]
---
## Statement

Every hereditarily paracompact Hausdorff space of cardinality below
every measurable cardinal is hereditarily realcompact.

## Proof

Each subspace is paracompact and Hausdorff, and its cardinality
still lies below every measurable cardinal. The realcompactness
criterion for paracompact Hausdorff spaces therefore applies to each
subspace.
$\blacksquare$
