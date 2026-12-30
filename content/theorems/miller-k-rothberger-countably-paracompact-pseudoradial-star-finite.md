---
name: Star-finite refinements of pseudoradial $k$-Rothberger spaces in the Miller model
kind: implication
hypotheses: [countably-paracompact, pseudoradial, k-rothberger]
conclusion: strongly-paracompact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.stronglyParacompact_of_pseudoradial_miller
lean_proof: "TopologyByExample.CoverGames.stronglyParacompact_of_pseudoradial_miller (X := X) a1 h3"
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[countably paracompact](../properties/countably-paracompact.md)
[pseudoradial](../properties/pseudoradial.md)
[$k$-Rothberger](../properties/k-rothberger.md) space is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

As in the [compactly coherent case](miller-k-rothberger-countably-paracompact-k1-space-star-finite.md),
we have the Lindelöf property and
[eventual compact selections](miller-k-rothberger-eventual-compact-selections.md).
Apply the [pseudoradial argument](strategic-k-menger-countably-paracompact-pseudoradial-star-finite.md)
to the resulting diagonal. Each shifted union of closed sets is closed
because only finitely many terms meet any compact set. Their complements
give the same open exhaustion and hence a star-finite refinement. $\blacksquare$
