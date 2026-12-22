---
name: Menger selection on ω-Lindelöf spaces in the Miller model
kind: implication
hypotheses: [menger, omega-lindelof]
conclusion: omega-menger
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.omegaMenger_of_miller
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[Menger](../properties/menger.md)
[$\omega$-Lindelöf](../properties/omega-lindelof.md) space is
[$\omega$-Menger](../properties/omega-menger.md).

## Proof

The Miller principles give [Menger productivity](miller-model-products.md)
for separable metrizable spaces. Apply the
[selection theorem for $\omega$-Lindelöf spaces](menger-productivity-omega-lindelof.md).
$\blacksquare$
