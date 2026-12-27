---
name: "Discrete subspaces of Noetherian spaces"
kind: implication
hypotheses: [noetherian]
conclusion: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space has
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).

## Proof

Every subspace is compact. A cover of a discrete subspace by
singletons has a finite subcover only when the subspace is finite. $\blacksquare$
