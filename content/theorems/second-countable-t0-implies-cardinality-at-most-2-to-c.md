---
name: Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- second-countable
- t0
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
---
## Statement

Every [second countable](../properties/second-countable.md)
[T₀](../properties/t0.md) space has
[cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

By the
[cardinal upper bound for second-countable T₀ spaces](second-countable-t0-cardinal-upper-bound.md),
$|X| \le \mathfrak{c} \le 2^{\mathfrak{c}}$. $\blacksquare$
