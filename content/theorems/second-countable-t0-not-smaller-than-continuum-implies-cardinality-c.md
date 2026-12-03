---
name: Every second countable T₀ space whose cardinality is not less than the continuum
  has cardinality equal to the continuum
kind: implication
hypotheses:
- second-countable
- t0
- ~cardinality-less-than-c
conclusion: cardinality-c
status: lean
lean: TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less
---
## Statement

Every [second countable](../properties/second-countable.md)
[T₀](../properties/t0.md) space whose cardinality is
[not smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md)
has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

By the
[cardinal upper bound for second-countable T₀ spaces](second-countable-t0-cardinal-upper-bound.md),
$|X| \le \mathfrak{c}$. By hypothesis $|X| \ge \mathfrak{c}$, so
$|X| = \mathfrak{c}$. $\blacksquare$
