---
name: 'Anticompact $k$-Rothberger spaces are $\omega$-Rothberger'
kind: implication
hypotheses: [anticompact, k-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_3
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k13_3 _ _ inferInstance h2)"
---
## Statement

Anticompact $k$-Rothberger spaces are $\omega$-Rothberger.

## Proof

Every finite set is compact, and by [anticompactness](../properties/anticompact.md) every compact
set is finite. The two kinds of cover coincide, so the same single choices work in both selection
principles. $\blacksquare$
