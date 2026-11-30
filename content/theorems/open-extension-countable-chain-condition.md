---
name: An open extension satisfies the countable chain condition iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.OpenExtension.countableChainCondition_iff
---
## Statement

$X^{\triangledown}$ [satisfies the countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

*If $X$ satisfies the countable chain condition.* Let $\mathcal{U}$ be a family of pairwise disjoint nonempty open sets of $X^{\triangledown}$. If $X^{\triangledown} \in \mathcal{U}$, every other member is disjoint from $X^{\triangledown}$ and so empty, so $\mathcal{U} = \{X^{\triangledown}\}$. Otherwise no member contains $p$, so the members are pairwise disjoint nonempty open sets of $X$, and there are countably many.

*If $X^{\triangledown}$ satisfies the countable chain condition.* Pairwise disjoint nonempty open sets of $X$ are pairwise disjoint nonempty open sets of $X^{\triangledown}$, so there are countably many. $\blacksquare$
