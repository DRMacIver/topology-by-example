---
name: Countable non-discrete spaces are not countable dense homogeneous
kind: implication
hypotheses:
- countable
- ~discrete
conclusion: ~countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh
---
## Statement

No [countable](../properties/countable.md) non-[discrete](../properties/discrete.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

If $X$ is countable and not discrete, pick a non-isolated point $x_0 \in X$. Then both $X$ and $X \setminus \{x_0\}$ are countable dense subsets of $X$, yet no bijection of $X$ maps $X$ onto the proper subset $X \setminus \{x_0\}$. $\blacksquare$
