---
name: 'A first countable Hausdorff space of density at most $\mathfrak c$ has cardinality at most $\mathfrak c$'
kind: implication
hypotheses: [t2, first-countable, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c13_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c13_1 _ _ inferInstance inferInstance h3)"
---
## Statement

A first countable Hausdorff space of density at most $\mathfrak c$ has cardinality at most
$\mathfrak c$.

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$. Each point is the limit of a sequence in $D$,
obtained by choosing a point in each member of a decreasing countable neighbourhood base. A sequence
has at most one limit by the Hausdorff property. There are at most $\mathfrak c^{\aleph_0}=\mathfrak
c$ such sequences. $\blacksquare$
