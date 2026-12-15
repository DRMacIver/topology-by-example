---
name: A space that has cardinality equal to $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- cardinality-2-to-c
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)
---
## Statement

If a space $X$ [has cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md), then $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Substituting $|X|=2^{\mathfrak{c}}$ reduces the bound to
$2^{\mathfrak{c}}\le 2^{\mathfrak{c}}$. $\blacksquare$
