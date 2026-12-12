---
name: Meagreness of nowhere locally compact σ-compact KC spaces
kind: implication
hypotheses: [sigma-compact, kc-space, nowhere-locally-compact]
conclusion: ~second-category
status: lean
lean_proof: not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere
lean: TopologyByExample.meagre_of_sigmaCompact_kc_nowhere
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [KC space](../properties/kc-space.md) that is [nowhere locally compact](../properties/nowhere-locally-compact.md) is [of first category](../properties/second-category.md).

## Proof

Cover the space by countably many compact sets. Each is closed by the KC property and has empty interior, so each is nowhere dense. $\blacksquare$
