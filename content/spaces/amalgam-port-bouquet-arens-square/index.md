---
name: "Amalgam port bouquet arens square"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortArens.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortArens.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortArens.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortArens
  module: TopologyByExample.Spaces.LiphamSeparationWitnesses
forms:
  subject: "the amalgam port bouquet arens square"
---
## Definition

Placeholder.
