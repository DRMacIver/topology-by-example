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

Every second countable T₀ space whose cardinality is not less than the continuum has cardinality equal to the continuum.

## Proof

A countable base separates points, so mapping each point to the basic open sets containing it injects $X$ into the power set of a countable set. Consequently $|X|\le\mathfrak{c}$. The hypothesis gives the opposite inequality. $\blacksquare$
