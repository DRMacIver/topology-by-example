---
name: Private extension of the finite lower Vietoris hyperspace of the Noetherian space with binary branches
construction:
  operator: private-extension
  args: [lower-branch-mad]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension (TopologyByExample.FiniteLower TopologyByExample.BranchMAD.Space)
  module: TopologyByExample.Spaces.PrivateFiniteLower
forms:
  subject: the private extension of the finite lower Vietoris hyperspace of the Noetherian space with binary branches
---
## Definition

Adjoin two private isolated leaves to every point of the
[finite lower Vietoris hyperspace of the Noetherian space with binary branches](../lower-branch-mad/index.md),
with the [private extension topology](../../operators/private-extension.md).
