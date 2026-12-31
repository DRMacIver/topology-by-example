---
name: Compact neighbourhoods in paracompact Hurewicz spaces of countable spread under PFA
kind: implication
hypotheses: [countable-spread, paracompact, hurewicz, second-category]
conclusion: ~nowhere-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.somewhere_spread
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be [paracompact](../properties/paracompact.md),
[Hurewicz](../properties/hurewicz.md) and of
[countable spread](../properties/countable-spread.md).
If $X$ is of the [second category](../properties/second-category.md),
some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

Choose a [nonempty open Baire subspace](second-category-open-baire.md)
$Y$. It still has countable spread. Under PFA there are
[countably many nonempty open sets refining the closures of nonempty open sets](pfa-baire-spread-open-closures.md)
in $Y$. Apply the [finite selection theorem](hurewicz-finite-dense-region.md).
It gives a nonempty open set $W$ in $X$ such that $\overline W$ lies
in the closure of some finite subunion of each open cover.
By [paracompactness](paracompact-compact-finite-closures.md),
$\overline W$ is compact. $\blacksquare$
