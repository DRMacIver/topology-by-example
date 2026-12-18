---
name: "Doubled uniform bridge tree"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial}
lean:
  type: TopologyByExample.LiphamDoubled.DoubledUniformBridge
  module: TopologyByExample.Wip.LiphamDoubledWitnesses
forms:
  subject: "the doubled uniform bridge tree"
---
## Definition

Placeholder.
