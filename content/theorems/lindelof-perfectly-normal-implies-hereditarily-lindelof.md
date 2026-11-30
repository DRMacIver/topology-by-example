---
name: Lindelöf perfectly normal spaces are hereditarily Lindelöf
kind: implication
hypotheses: [lindelof, perfectly-normal]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
cross_ids:
  pi-base: [T000256, T000255]
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[perfectly normal](../properties/perfectly-normal.md) space is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

By the [equivalent form of hereditary Lindelöfness](../properties/hereditarily-lindelof.md)
it suffices to show that every open set $U$ is Lindelöf. Its complement is closed,
hence a $G_\delta$ set, $X \setminus U = \bigcap_n W_n$ with each $W_n$ open. So
$U = \bigcup_n (X \setminus W_n)$ is a countable union of closed sets. Each
$X \setminus W_n$ is Lindelöf, as a closed subset of a Lindelöf space, and a
countable union of Lindelöf subspaces is Lindelöf: given a cover of $U$ by open
sets, countably many of them cover each $X \setminus W_n$, and together these
are countably many. $\blacksquare$
