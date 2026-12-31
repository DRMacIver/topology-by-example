---
name: Star-finite refinements of $k$-Rothberger $k_1$-spaces in the Miller model
kind: implication
hypotheses: [countably-paracompact, k1-space, k-rothberger]
conclusion: strongly-paracompact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.stronglyParacompact_of_kOne_miller
lean_proof: "TopologyByExample.CoverGames.stronglyParacompact_of_kOne_miller (X := X) a1 h3"
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[countably paracompact](../properties/countably-paracompact.md)
[$k$-Rothberger](../properties/k-rothberger.md)
[$k_1$-space](../properties/k1-space.md) is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

The proof of the [strategic $k$-Menger theorem](strategic-k-menger-countably-paracompact-k1-space-star-finite.md)
uses the strategy twice. First it gives a countable subcover. This follows
here from the Lindelöf property, since $k$-Rothberger implies
[$k$-Menger](k-rothberger-implies-k-menger.md) and hence
[Menger](k-menger-implies-menger.md).
Second, it selects a diagonal of closed sets eventually missing each compact set.
Under the Miller principles, [eventual compact selections](miller-k-rothberger-eventual-compact-selections.md)
give exactly this diagonal. The argument using compact coherence to obtain
a star-finite refinement now applies unchanged. $\blacksquare$
