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

Every separable space satisfies the
[countable chain condition](../properties/countable-chain-condition.md): every
family of pairwise disjoint nonempty open sets is countable.

## Proof

Let $D$ be a countable dense subset of $X$, and let $\mathcal{V}$ be a family of
pairwise disjoint nonempty open sets. Each $V \in \mathcal{V}$ meets $D$, so we
may choose $d_V \in V \cap D$. Since the members of $\mathcal{V}$ are pairwise
disjoint, the map $V \mapsto d_V$ is injective. It maps $\mathcal{V}$ into the
countable set $D$, so $\mathcal{V}$ is countable. $\blacksquare$
