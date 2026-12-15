---
name: A space that has weight at most $\mathfrak{c}$ has density at most continuum
kind: implication
hypotheses:
- weight-at-most-c
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c2_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [has weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), then $X$ [has density at most continuum](../properties/density-at-most-c.md).

## Proof

Take a basis of size at most $\mathfrak{c}$ and choose a point from
each nonempty member. Every nonempty open set contains a nonempty
basic open set, so it contains one of the chosen points. These points
form a dense set of size at most $\mathfrak{c}$. $\blacksquare$
