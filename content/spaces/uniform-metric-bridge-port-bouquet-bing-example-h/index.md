---
name: "Uniform metric bridge port bouquet bing example h"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamUniformPort.UniformPortBing.nontrivial}
lean:
  type: TopologyByExample.LiphamUniformPort.UniformPortBing
  module: TopologyByExample.Spaces.LiphamUniformPortWitnesses
forms:
  subject: "the uniform metric bridge port bouquet bing example h"
---
## Definition

Placeholder.
