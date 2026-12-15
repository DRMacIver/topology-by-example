---
name: 'Anticompact $\omega$-Rothberger spaces are $k$-Rothberger'
kind: implication
hypotheses: [anticompact, omega-rothberger]
conclusion: k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2)"
---
## Statement

Anticompact $\omega$-Rothberger spaces are $k$-Rothberger.

## Proof

Every finite set is compact, and by [anticompactness](../properties/anticompact.md) every compact
set is finite. The two kinds of cover coincide, so the same single choices work in both selection
principles. $\blacksquare$
