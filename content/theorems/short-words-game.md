---
name: 'Eventual coverage of finite sets on anticompact spaces'
kind: general
concerns:
  operators: [short-words]
  properties: [anticompact, strategically-k-menger, strategically-k-rothberger]
status: lean
lean: TopologyByExample.EventualCovers.wins
---
## Statement

Let $X$ be [anticompact](../properties/anticompact.md). A strategy
achieving [eventual coverage of finite sets](short-words-eventual.md)
makes $X$ [strategically $k$-Menger](../properties/strategically-k-menger.md).
If the strategy chooses at most one member per round, $X$ is
[strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

Every $k$-cover catches each finite set in one member, since finite
sets are compact. Use the given strategy, choosing an arbitrary member
whenever it would choose none. The chosen sets form a $k$-cover since
each compact set is finite and is therefore caught in every sufficiently
late round. $\blacksquare$
