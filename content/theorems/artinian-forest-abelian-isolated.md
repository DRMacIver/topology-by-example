---
name: An isolated point in a semiregular Artinian forest with abelian symmetry group
kind: implication
hypotheses: [artinian, semiregular, completely-normal, abelian-homeomorphism-group, ~r0]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.ArtinianSpace.isolated_of_abelian_forest
---
## Statement

A [semiregular](../properties/semiregular.md),
[completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has an [isolated point](../properties/has-isolated-point.md) if it fails
[$R_0$](../properties/r0.md).

## Proof

The space has [finitely many open sets](artinian-semiregular-implies-finitely-many-open-sets.md),
so its Kolmogorov quotient is [finite](finitely-many-open-sets-finite-kolmogorov-quotient.md).
The quotient is again semiregular and completely normal. Order it so
that open sets are upper sets. Failure of $R_0$ gives a strict comparison.
As in the [rigidity argument for finite forests](rigid-finite-semiregular-forest.md),
there are distinct maximal points whose transposition preserves the order.

If neither fibre is a singleton, [commutativity](indiscrete-fibres-abelian.md)
forces both to have size two. The transposition then lifts to a homeomorphism
interchanging the fibres. This contradicts commutativity with the
transposition inside the first fibre. A singleton fibre over a maximal
point gives an isolated point. $\blacksquare$
