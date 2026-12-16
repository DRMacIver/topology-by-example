---
name: 'Connected door spaces are biconnected'
kind: implication
hypotheses: [connected, door]
conclusion: biconnected
status: lean
lean: TopologyByExample.biconnected_of_connected_door
---
## Statement

Every [connected](../properties/connected.md) [door space](../properties/door.md)
is [biconnected](../properties/biconnected.md).

## Proof

Suppose $S,T$ are disjoint connected subsets each containing at least
two points. Each admits a nonempty proper relatively open subset, say
$U\subseteq S$ and $V\subseteq T$, since a singleton or its complement
is open. Neither $U$ nor $V$ is relatively closed, by connectedness.
Then $U\cup(T\setminus V)$ cannot be closed, by restriction to $S$,
and cannot be open, by restriction to $T$. $\blacksquare$
