---
name: A space that is hemicompact is Markov k-Rothberger
kind: implication
hypotheses:
- hemicompact
conclusion: markov-k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k1_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is hemicompact](../properties/hemicompact.md), then $X$ [is Markov k-Rothberger](../properties/markov-k-rothberger.md).

## Proof

Choose compact sets $K_0,K_1,\dots$ in $X$ such that every compact subset
of $X$ lies in some $K_n$. For each turn $n$ and each possible $k$-cover,
fix a member of that cover containing $K_n$. Playing this member uses only
the turn number and the current cover. Every compact subset of $X$ lies in
the set chosen on some turn, so the strategy wins. $\blacksquare$
