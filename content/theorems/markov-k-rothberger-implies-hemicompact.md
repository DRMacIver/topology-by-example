---
name: A space that is Markov k-Rothberger is hemicompact
kind: implication
hypotheses:
- markov-k-rothberger
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.k1_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)
---
## Statement

If a space $X$ [is Markov k-Rothberger](../properties/markov-k-rothberger.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

If $X$ is compact, take $K_n=X$ for every $n$. Otherwise fix a winning
Markov strategy for the second player. Let $S_n$ be the intersection of
its responses to all $k$-covers on turn $n$.

*Every compact set lies in some $S_n$.* Suppose a compact set $C$ were
contained in none of them. On each turn $n$ the first player could then
present a cover whose response fails to contain $C$. Earlier moves cannot
affect that response, so no selected set would contain $C$.

*Each $S_n$ lies in a compact set.* For a compact set $C$, let $C^*$ be
the intersection of all open sets containing $C$. This set is compact.
Indeed, given a cover of $C^*$ by open sets of $X$, finitely many cover
$C$. Their union is open and contains $C$, so it contains $C^*$.

If $S_n$ lay in no compact set, then for each compact $C$ some point of
$S_n$ would lie outside $C^*$. Thus $C$ would have an open superset
missing a point of $S_n$. All open sets missing at least one point of
$S_n$ would form a $k$-cover. Yet the response to this cover on turn $n$
must contain $S_n$, a contradiction.

Choose a compact $K_n$ containing $S_n$ for each $n$. Every compact
subset of $X$ then lies in some $K_n$. $\blacksquare$
