---
name: A strict upper bound of $2^{\mathfrak c}$ implies the weak bound
kind: implication
hypotheses: [cardinality-less-than-2-to-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.Cardinals.power_le_of_lt
---
## Statement

If $|X|<2^{\mathfrak c}$, then $|X|\leq 2^{\mathfrak c}$.

## Proof

Every strict inequality implies the corresponding weak inequality. $\blacksquare$
