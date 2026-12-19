---
name: "Doubled thin bridge product sigma reals"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamThin.DoubledThin.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamThin.DoubledThin.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamThin.DoubledThin.nontrivial}
lean:
  type: TopologyByExample.LiphamThin.DoubledThin
  module: TopologyByExample.Spaces.LiphamThinProductWitnesses
forms:
  subject: "the doubled thin bridge product sigma reals"
---
## Definition

Placeholder.
