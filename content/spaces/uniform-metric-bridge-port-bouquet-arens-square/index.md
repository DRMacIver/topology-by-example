---
name: "Uniform metric bridge port bouquet arens square"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamUniformPort.UniformPortArens.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamUniformPort.UniformPortArens.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamUniformPort.UniformPortArens.nontrivial}
lean:
  type: TopologyByExample.LiphamUniformPort.UniformPortArens
  module: TopologyByExample.Spaces.LiphamSeparationWitnesses
forms:
  subject: "the uniform metric bridge port bouquet arens square"
---
## Definition

Placeholder.
