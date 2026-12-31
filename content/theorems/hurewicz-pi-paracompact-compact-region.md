---
name: Compact neighbourhoods in paracompact Hurewicz spaces with a countable π-base
kind: implication
hypotheses: [paracompact, countable-pi-weight, hurewicz, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.somewhere_pi
---
## Statement

A [paracompact](../properties/paracompact.md)
[Hurewicz](../properties/hurewicz.md) space of the
[second category](../properties/second-category.md) with a
[countable π-base](../properties/countable-pi-weight.md)
has a [compact neighbourhood](../properties/nowhere-locally-compact.md)
at some point.

## Proof

Use the π-base in the [finite selection theorem](hurewicz-finite-dense-region.md)
with $Y=X$. It gives a nonempty open set $W$ such that the closure of
some finite subunion of each open cover contains $\overline W$.
By [paracompactness](paracompact-compact-finite-closures.md),
$\overline W$ is compact. $\blacksquare$
