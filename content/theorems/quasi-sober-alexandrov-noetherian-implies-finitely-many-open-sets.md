---
name: 'Quasi-sober Noetherian Alexandrov spaces have finitely many open sets'
kind: implication
hypotheses: [quasi-sober, alexandrov, noetherian]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.finite_opens_of_quasiSober_alexandrov_noetherian
cross_ids:
  pi-base: [T000931]
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) [Noetherian](../properties/noetherian.md) [Alexandrov](../properties/alexandrov.md) space has finitely many open sets.

## Proof

Call two points equivalent if they lie in the same open sets.
We show by Noetherian induction that each closed set $F$ meets only
finitely many equivalence classes. This is clear for the empty set
and follows by induction if $F$ is a union of two proper closed subsets.

Otherwise $F$ has a generic point $p$. Its least open neighbourhood $U$
meets $F$ precisely in the class of $p$. Indeed, every point of $F$
belongs to the closure of $p$, and every point of $U$ belongs to every
open set containing $p$. By induction the proper closed subset
$F\setminus U$ meets only finitely many classes, proving the claim.
Apply it to the whole space. Each open set is a union of classes,
so there are only finitely many possibilities. $\blacksquare$
