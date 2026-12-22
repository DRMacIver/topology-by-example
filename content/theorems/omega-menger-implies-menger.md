---
name: Every $\omega$-Menger space is Menger
kind: implication
hypotheses: [omega-menger]
conclusion: menger
status: lean
lean: TopologyByExample.CoverGames.menger_of_omega
cross_ids:
  pi-base: [T000362]
---
## Statement

Every [$\omega$-Menger](../properties/omega-menger.md) space is
[Menger](../properties/menger.md).

## Proof

Given a sequence of open covers, if one has a finite subcover, take it
and make empty choices elsewhere. Otherwise the finite unions from each
cover form an $\omega$-cover, since they cover every finite subset and
none is the whole space. Select finitely many unions per turn to form an
$\omega$-cover. Replacing each union by its finitely many constituents
gives the desired selections. $\blacksquare$
