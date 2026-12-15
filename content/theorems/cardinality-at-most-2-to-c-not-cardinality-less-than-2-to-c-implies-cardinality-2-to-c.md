---
name: A space that has cardinality at most $2^{\mathfrak{c}}$ and does not have cardinality less than $2^{\mathfrak c}$ has cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- cardinality-at-most-2-to-c
- ~cardinality-less-than-2-to-c
conclusion: cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_1 _ h1 h2 hn)
---
## Statement

If a space $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) and [does not have cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md), then $X$ [has cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

The inequality $|X|\le 2^{\mathfrak{c}}$ is either strict or an
equality. The second hypothesis rules out strict inequality. $\blacksquare$
