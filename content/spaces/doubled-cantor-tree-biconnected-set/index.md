---
name: "Doubled cantor tree biconnected set"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamDoubled.DoubledPlanar.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamDoubled.DoubledPlanar.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamDoubled.DoubledPlanar.nontrivial}
lean:
  type: TopologyByExample.LiphamDoubled.DoubledPlanar
  module: TopologyByExample.Spaces.LiphamDoubledWitnesses
forms:
  subject: "the doubled cantor tree biconnected set"
---
## Definition

Placeholder.
