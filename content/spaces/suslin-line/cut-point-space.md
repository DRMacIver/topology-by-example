---
value: true
status: lean
lean: TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
lean_proof: >-
  { toConnectedSpace := inferInstance, cut := fun p ↦
  TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
  (exists_lt p).choose_spec (exists_gt p).choose_spec }
---
The Suslin line is [connected](connected.md) and has no endpoints.
Deleting any point separates it into two nonempty open rays.
