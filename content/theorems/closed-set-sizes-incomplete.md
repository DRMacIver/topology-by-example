---
name: Uncountable separable locally countable spaces whose closed sets are countable or cocountable are not Dieudonné complete
kind: general
concerns: {properties: [dieudonne-complete, locally-countable, separable]}
status: lean
lean: TopologyByExample.Independence.ClosedSizes.not_dieudonneComplete
---
## Statement

Suppose $X$ is uncountable, [locally countable](../properties/locally-countable.md)
and [separable](../properties/separable.md). If each closed set is
countable or has countable complement, $X$ is not
[Dieudonné complete](../properties/dieudonne-complete.md).

## Proof

For any compatible uniformity and any entourage $V$, take an open
symmetric entourage $W$ with $W\circ W\subseteq V$. The $W$-balls about a
countable dense set cover $X$. One such ball must be uncountable, hence
has countable complement by the closed-set hypothesis. Its square lies
in $V$.

Thus the filter of sets with countable complement is Cauchy. It cannot
converge, since each point has a countable neighbourhood. $\blacksquare$
