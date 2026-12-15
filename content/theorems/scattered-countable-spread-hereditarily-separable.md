---
name: Countable spread gives hereditary separability in scattered spaces
kind: implication
hypotheses: [scattered, countable-spread]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.Cardinals.Standard.hereditarilySeparable_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space of [countable spread](../properties/countable-spread.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Let $Y$ be any subspace. Its isolated points form a discrete subspace, hence a countable set.
They are dense in $Y$, since each nonempty relatively open set has an isolated point and that
point is isolated in $Y$. $\blacksquare$
