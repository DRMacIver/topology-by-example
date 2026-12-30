---
name: Semiregular spaces with countably many regular open sets
kind: implication
hypotheses: [countably-many-regular-open-sets, semiregular]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.finiteOpens_of_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

The [regular open sets are finite in number](finite-regular-open-algebra.md)
and form a base by semiregularity. Every open set is the union of
a subfamily of this finite base, so only finitely many open sets are
possible. $\blacksquare$
