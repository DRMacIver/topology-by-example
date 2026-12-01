---
name: A countable compactness consequence of pseudocompactness
kind: general
status: lean
lean: TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact
---
## Statement

Every completely regular, pseudocompact, countably paracompact space is countably compact.

## Proof

A countable open cover has a locally finite open refinement. The [locally finite family theorem](pseudocompact-locally-finite-open.md) says that only finitely many members of this refinement are nonempty. Choose one original cover member containing each of them. These finitely many original members cover the space. $\blacksquare$
