---
name: 'Anticompact $\omega$-Menger spaces are $k$-Menger'
kind: implication
hypotheses: [anticompact, omega-menger]
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2)"
---
## Statement

Anticompact $\omega$-Menger spaces are $k$-Menger.

## Proof

In an [anticompact space](../properties/anticompact.md) the compact subsets are exactly the finite
subsets. Thus a $k$-cover is precisely an $\omega$-cover, both for the given covers and for the
family obtained by making finite selections. $\blacksquare$
