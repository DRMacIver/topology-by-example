---
name: "Cantor tree biconnected set sequential refinement"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamRefined.SequentialRefinement.nontrivial}
lean:
  type: TopologyByExample.LiphamRefined.SequentialRefinement
  module: TopologyByExample.Spaces.LiphamRefinedWitnesses
forms:
  subject: "the cantor tree biconnected set sequential refinement"
---
## Definition

Placeholder.
