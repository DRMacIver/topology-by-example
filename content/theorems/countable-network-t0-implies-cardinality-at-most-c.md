---
name: 'A $T_0$ space with a countable network has cardinality at most $\mathfrak c$'
kind: implication
hypotheses: [countable-network, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c10_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance)"
---
## Statement

A $T_0$ space with a countable network has cardinality at most $\mathfrak c$.

## Proof

For a countable network $\mathcal N$, send each point to the subfamily of $\mathcal N$ containing
it. Given distinct points, some open set contains exactly one of them. A network member containing
that point and contained in the open set distinguishes their images. This embeds the underlying set
into the power set of $\mathcal N$. $\blacksquare$
