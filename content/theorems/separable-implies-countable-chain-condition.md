---
name: Separable spaces satisfy the countable chain condition
kind: implication
hypotheses: [separable]
conclusion: countable-chain-condition
axioms: []
status: lean
lean: TopologyByExample.countableChainCondition_of_separableSpace
cross_ids:
  pi-base: [T000021]
---
## Statement

In a separable space every family of pairwise disjoint nonempty open sets is
countable.

## Proof

Let $D$ be a countable dense subset and $\mathcal{V}$ a family of pairwise
disjoint nonempty open sets. Each $V \in \mathcal{V}$ meets $D$; choose
$d_V \in V \cap D$. As the members of $\mathcal{V}$ are disjoint, $V \mapsto d_V$
is injective, so $\mathcal{V}$ is countable. $\blacksquare$
