---
name: Under CH every space of cardinality continuum has cardinality $\aleph_1$
kind: implication
axioms: [ch]
hypotheses: [cardinality-c]
conclusion: cardinality-aleph-one
status: lean
lean: TopologyByExample.ForbiddenTriples.aleph_one_of_ch
lean_proof: TopologyByExample.ForbiddenTriples.aleph_one_of_ch _ a1 h1
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), every space of
[cardinality continuum](../properties/cardinality-c.md) has
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Substitute $\mathfrak c=\aleph_1$ in $|X|=\mathfrak c$. $\blacksquare$
