---
name: 'Weakly locally compact $\sigma$-compact spaces are hemicompact'
kind: implication
hypotheses: [weakly-locally-compact, sigma-compact]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CompactTests.weak_sigma_hemi
---
## Statement

Weakly locally compact $\sigma$-compact spaces are hemicompact.

## Proof

Write the space as a countable union of compact sets $C_n$. Cover
each $C_n$ by the interiors of finitely many compact neighbourhoods.
Let $K_n$ be the union of all the neighbourhoods chosen through stage $n$.
These sets are compact and their interiors form an increasing cover,
so every compact subset lies in one of them. $\blacksquare$
