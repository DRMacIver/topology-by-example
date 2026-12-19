---
name: "Amalgam port bouquet discrete naturals"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortNaturals.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortNaturals.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortNaturals.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortNaturals
  module: TopologyByExample.Spaces.LiphamPortWitnesses
forms:
  subject: "the amalgam port bouquet discrete naturals"
---
## Definition

Placeholder.
