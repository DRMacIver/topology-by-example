---
name: A Rothberger strategy bounds the size of real images
kind: implication
hypotheses: [strategically-rothberger]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_strategicallyRothberger
---
## Statement

Every [strategically Rothberger](../properties/strategically-rothberger.md)
space is [functionally countable](../properties/functionally-countable.md).

## Proof

The strategy passes to each [continuous image](rothberger-countable-images.md).
In a subspace of the real line all points are $G_\delta$ sets.
The [countability theorem](strategically-rothberger-gdelta-points-implies-countable.md)
therefore applies to each real image. $\blacksquare$
