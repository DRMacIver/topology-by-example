---
name: Open components in pseudocompact pseudoradial F-spaces
kind: implication
hypotheses: [pseudocompact, f-space, pseudoradial]
conclusion: open-components
status: lean
lean: TopologyByExample.PseudocompactSpace.openComponents_of_pseudoradial
lean_proof: "@TopologyByExample.PseudocompactSpace.openComponents_of_pseudoradial X t h1 h2 h3"
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[pseudoradial](../properties/pseudoradial.md) [F-space](../properties/f-space.md)
has [open components](../properties/open-components.md).

## Proof

In a pseudoradial F-space [cozero sets are closed](pseudoradial-f-space-closed-cozeros.md).
Pseudocompactness then gives [connected clopen neighbourhoods](pseudocompact-closed-cozeros-components.md)
at every point. $\blacksquare$
