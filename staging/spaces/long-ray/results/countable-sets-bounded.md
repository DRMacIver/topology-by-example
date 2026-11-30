---
name: Countable sets are bounded above
status: lean
lean: TopologyByExample.LongRay.bddAbove_of_countable
order: 4
---
## Statement

Every countable subset of $L$ has an upper bound in $L$.

## Proof

Let $S \subseteq L$ be countable. Its set of first coordinates is a countable set of countable
ordinals, so [it has an upper bound](../../omega-one/results/countable-sets-bounded.md) $\mu \in \omega_1$.
Every point of $S$ has first coordinate at most $\mu$, so it lies below $(\mu + 1, 0)$. $\blacksquare$
