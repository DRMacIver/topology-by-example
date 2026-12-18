---
name: Well-based spaces have property $\alpha_1$
kind: implication
hypotheses: [well-based]
conclusion: alpha-1
status: lean
lean: TopologyByExample.RadialMore.WellBased.alphaOne
cross_ids:
  pi-base: [T000895]
---
## Statement

Every [well-based](../properties/well-based.md) space has
[property $\alpha_1$](../properties/alpha-1.md).

## Proof

At the common limit $x$ of the countably infinite sets $S_n$, take a
decreasing neighbourhood base indexed by a well-order. If the index
order has a countable cofinal subset, the
[first countable diagonal argument](first-countable-implies-alpha-1.md)
applies at $x$.

Otherwise every countable family of neighbourhoods of $x$ has a
neighbourhood as its intersection. Indeed, choose a basic neighbourhood
inside each member. The indices are bounded, so the basic neighbourhood
at an upper bound lies inside the intersection. Thus the
[least neighbourhood argument](p-space-implies-alpha-1.md) works at $x$
in the countable subspace $\{x\}\cup\bigcup_n S_n$. $\blacksquare$
