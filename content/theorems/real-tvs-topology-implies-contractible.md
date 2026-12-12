---
name: Spaces with a real TVS topology are contractible
kind: implication
hypotheses: [real-tvs-topology]
conclusion: contractible
status: lean
lean: TopologyByExample.contractible_of_vector
---
## Statement

Spaces with a real TVS topology are contractible.

## Proof

The continuous map $(x,t)\mapsto (1-t)x$ deforms the identity to the constant map at zero. $\blacksquare$
