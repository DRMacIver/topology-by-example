---
name: Strategically Menger spaces are powerfully Lindelöf
kind: implication
hypotheses: [strategically-menger]
conclusion: powerfully-lindelof
status: lean
lean: TopologyByExample.PowerfullyLindelof.of_strategicallyMenger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space is [powerfully Lindelöf](../properties/powerfully-lindelof.md).

## Proof

Apply the [countable product theorem](strategically-menger-countable-products.md)
with every factor equal to the given space. $\blacksquare$
