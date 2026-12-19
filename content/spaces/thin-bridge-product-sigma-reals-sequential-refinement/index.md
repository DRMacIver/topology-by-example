---
name: "Thin bridge product sigma reals sequential refinement"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamThin.ThinRefinement.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamThin.ThinRefinement.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamThin.ThinRefinement.nontrivial}
lean:
  type: TopologyByExample.LiphamThin.ThinRefinement
  module: TopologyByExample.Spaces.LiphamThinProductWitnesses
forms:
  subject: "the thin bridge product sigma reals sequential refinement"
---
## Definition

Placeholder.
