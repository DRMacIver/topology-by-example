---
name: "Amalgam port bouquet omega one plus one"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortOmegaOnePlusOne.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortOmegaOnePlusOne.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortOmegaOnePlusOne.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortOmegaOnePlusOne
  module: TopologyByExample.Spaces.LiphamPortWitnesses
forms:
  subject: "the amalgam port bouquet omega one plus one"
---
## Definition

Placeholder.
