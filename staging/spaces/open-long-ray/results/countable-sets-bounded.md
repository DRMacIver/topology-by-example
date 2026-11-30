---
name: Countable sets are bounded above
status: lean
lean: TopologyByExample.OpenLongRay.bddAbove_of_countable
order: 1
---
## Statement

Every countable subset of $M$ has an upper bound in $M$.

## Proof

Let $S \subseteq M$ be countable. As a subset of the long ray it
[has an upper bound $u$](../../long-ray/results/countable-sets-bounded.md). The larger of $u$ and $r_0$
lies in $M$ and bounds $S$. $\blacksquare$
