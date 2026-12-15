---
name: Equality in the cardinality bound $2^{\mathfrak c}$
kind: implication
hypotheses: [cardinality-at-most-2-to-c, ~cardinality-less-than-2-to-c]
conclusion: cardinality-2-to-c
status: lean
lean: TopologyByExample.Cardinals.power_eq_of_le_not_lt
---
## Statement

If $|X|\leq 2^{\mathfrak c}$ and $|X|$ is no smaller than $2^{\mathfrak c}$, then $|X|=2^{\mathfrak c}$.

## Proof

The two inequalities give equality by antisymmetry. $\blacksquare$
