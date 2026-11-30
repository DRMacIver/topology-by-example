---
name: Hereditarily Lindelöf spaces satisfy the countable chain condition
kind: implication
hypotheses: [hereditarily-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open sets. By the
[equivalent form of hereditary Lindelöfness](../properties/hereditarily-lindelof.md)
there is a countable subfamily $\mathcal{T} \subseteq \mathcal{S}$ with the same
union. Let $S \in \mathcal{S}$ and pick $x \in S$. Then $x \in T$ for some
$T \in \mathcal{T}$, so $S$ and $T$ meet, and since the members of $\mathcal{S}$
are pairwise disjoint, $S = T$. So $\mathcal{S} = \mathcal{T}$ is countable.
$\blacksquare$
