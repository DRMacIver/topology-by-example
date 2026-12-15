---
name: A space that has cardinality less than $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- cardinality-less-than-2-to-c
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_4
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)
---
## Statement

If a space $X$ [has cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md), then $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

A strict upper bound is also an upper bound, so
$|X|<2^{\mathfrak{c}}$ implies $|X|\le 2^{\mathfrak{c}}$. $\blacksquare$
