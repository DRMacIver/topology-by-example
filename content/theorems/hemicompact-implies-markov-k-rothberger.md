---
name: 'Hemicompact spaces are Markov $k$-Rothberger'
kind: implication
hypotheses: [hemicompact]
conclusion: markov-k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k1_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance)"
---
## Statement

Hemicompact spaces are Markov $k$-Rothberger.

## Proof

Let $(K_n)$ be a sequence of compact sets cofinal among the compact subsets under inclusion. At turn
$n$ choose a member of the current $k$-cover containing $K_n$. Every compact set lies in one of the
chosen members, and the choice needs only the cover and the turn number. $\blacksquare$
