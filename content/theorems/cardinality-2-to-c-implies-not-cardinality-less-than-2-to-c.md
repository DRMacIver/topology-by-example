---
name: Cardinality $2^{\mathfrak c}$ excludes a strict bound by $2^{\mathfrak c}$
kind: implication
hypotheses: [cardinality-2-to-c]
conclusion: ~cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.Cardinals.power_not_lt_of_eq
---
## Statement

If $|X|=2^{\mathfrak c}$, then $|X|<2^{\mathfrak c}$ is impossible.

## Proof

A cardinal cannot be strictly smaller than itself. $\blacksquare$
