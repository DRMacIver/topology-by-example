---
name: Closed-point wedge sum preserves countable extent
kind: transfer
operator: wedge
clauses:
  - [~arg1.countable-extent, ~arg2.countable-extent, result.countable-extent]
status: lean
lean: TopologyByExample.wedge_countableExtent
---
## Statement

If $X$ and $Y$ have [countable extent](../properties/countable-extent.md), then so does their closed-point wedge sum $X \vee Y$.

## Proof

If either summand lacks a closed point, $X \vee Y$ is a singleton and has no uncountable subsets. Otherwise, $X \vee Y$ is covered by the continuous images of $X$ and $Y$, so any uncountable subset $S \subseteq X \vee Y$ has uncountable preimage in $X$ or in $Y$. An accumulation point of that preimage in the corresponding summand maps to an accumulation point of $S$ in $X \vee Y$. $\blacksquare$
