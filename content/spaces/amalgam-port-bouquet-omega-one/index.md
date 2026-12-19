---
name: "Amalgam port bouquet omega one"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortOmegaOne.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortOmegaOne.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortOmegaOne.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortOmegaOne
  module: TopologyByExample.Spaces.LiphamPortWitnesses
forms:
  subject: "the amalgam port bouquet omega one"
---
## Definition

Placeholder.
