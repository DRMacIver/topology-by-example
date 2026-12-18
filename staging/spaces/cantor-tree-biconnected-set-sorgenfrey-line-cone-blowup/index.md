---
name: "Cantor tree biconnected set sorgenfrey line cone blowup"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SorgenfreyCone.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.SorgenfreyCone.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SorgenfreyCone.nontrivial}
lean:
  type: TopologyByExample.SorgenfreyCone
  module: TopologyByExample.Wip.LiphamConeWitnesses
forms:
  subject: "the cantor tree biconnected set sorgenfrey line cone blowup"
---
## Definition

Placeholder.
