---
name: 'Markov $k$-Rothberger spaces are hemicompact'
kind: implication
hypotheses: [markov-k-rothberger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.k1_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k1_2 _ _ h1)"
---
## Statement

Markov $k$-Rothberger spaces are hemicompact.

## Proof

The constant sequence $X$ suffices if $X$ is compact. Otherwise $k$-covers exist. For each $n$ let
$S_n$ be the intersection of all responses the winning strategy can make at turn $n$. Every compact
set lies in some $S_n$. Indeed, if a compact set escaped each $S_n$, one could play at each turn a
cover provoking a response which misses part of that set. The Markov condition makes these plays
compatible.

Each $S_n$ is contained in a compact set. To see this, the intersection of all open supersets of a
compact set $K$ is compact, since a finite union of open sets covering $K$ covers that intersection
too. If no compact set contained $S_n$, each compact $K$ would therefore have an open superset
missing a point of $S_n$. All such open sets would form a $k$-cover with no possible response at
turn $n$.

Choose a compact superset of each $S_n$. The resulting sequence is cofinal. $\blacksquare$
