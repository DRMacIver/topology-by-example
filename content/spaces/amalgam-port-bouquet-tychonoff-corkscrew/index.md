---
name: "Amalgam port bouquet tychonoff corkscrew"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortCorkscrew.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortCorkscrew.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortCorkscrew.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortCorkscrew
  module: TopologyByExample.Spaces.LiphamSeparationWitnesses
forms:
  subject: "the amalgam port bouquet tychonoff corkscrew"
---
## Definition

Placeholder.
