---
name: Countable real images of star-Lindelöf pseudoradial F-spaces
kind: implication
hypotheses: [f-space, pseudoradial, star-lindelof]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FSpace.functionallyCountable_of_pseudoradial_starLindelof
---
## Statement

Every [star-Lindelöf](../properties/star-lindelof.md)
[pseudoradial](../properties/pseudoradial.md)
[F-space](../properties/f-space.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

In a pseudoradial F-space
[cozero sets are closed](pseudoradial-f-space-closed-cozeros.md).
Star-Lindelöfness therefore gives
[countable real images](closed-cozeros-star-lindelof-countable-images.md).
$\blacksquare$
