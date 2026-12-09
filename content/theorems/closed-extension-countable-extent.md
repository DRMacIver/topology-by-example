---
name: A closed extension preserves countable extent
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.countable-extent, result.countable-extent]
status: lean
lean: TopologyByExample.closedExtension_countableExtent
---
## Statement

If $X$ has [countable extent](../properties/countable-extent.md), then so does its closed extension $X^*$.

## Proof

Every uncountable subset $S \subseteq X^*$ meets $X$ in an uncountable subset $S \cap X$. By countable extent of $X$, $S \cap X$ has an accumulation point in $X$, which remains an accumulation point of $S$ in $X^*$. $\blacksquare$
