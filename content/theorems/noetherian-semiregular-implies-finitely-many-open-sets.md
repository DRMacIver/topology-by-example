---
name: Noetherian semiregular spaces have finitely many open sets
kind: implication
hypotheses: [noetherian, semiregular]
conclusion: finitely-many-open-sets
status: lean
lean: TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) [semiregular](../properties/semiregular.md) space has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

In a Noetherian space the closure of an open set $U$ is the union of the irreducible components meeting $U$, because a nonempty open subset of an irreducible set is dense in it. There are finitely many irreducible components, so only finitely many sets are closures of open sets, and in particular only finitely many regular open sets. If the space is semiregular the regular open sets form a base, so every open set is a union of members of this finite family. Hence there are only finitely many open sets. $\blacksquare$
