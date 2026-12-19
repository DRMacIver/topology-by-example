---
name: "Amalgam port bouquet bing example h"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPort.PortBing.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamPort.PortBing.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamPort.PortBing.nontrivial}
lean:
  type: TopologyByExample.LiphamPort.PortBing
  module: TopologyByExample.Spaces.LiphamPortWitnesses
forms:
  subject: "the amalgam port bouquet bing example h"
---
## Definition

Placeholder.
