---
name: A compact neighbourhood in strongly Choquet Menger paracompact spaces
kind: implication
hypotheses: [strongly-choquet, paracompact, menger, ~empty-space-property]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.somewhere_of_choquet_paracompact
---
## Statement

Every nonempty [strongly Choquet](../properties/strongly-choquet.md)
[Menger](../properties/menger.md) [paracompact](../properties/paracompact.md) space
contains a compact set with nonempty interior.

## Proof

By the [selection theorem](choquet-open-selection-region.md) there is
a nonempty open set $W$ such that each open cover of $X$ has a finite
subfamily whose union has closure containing $W$, hence also
$\overline W$. The [compactness criterion](paracompact-compact-finite-closures.md)
applied to $\overline W$ gives a compact set with interior containing $W$. $\blacksquare$
