---
name: Connected extremally disconnected spaces are hyperconnected
kind: implication
hypotheses: [extremally-disconnected, connected]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
cross_ids:
  pi-base: [T000097]
---
## Statement

Every [connected](../properties/connected.md) space that is
[extremally disconnected](../properties/extremally-disconnected.md) (the closure of every
open set is open) is [hyperconnected](../properties/hyperconnected.md).

## Proof

Let $X$ be connected and extremally disconnected, and let $U$ and $V$ be nonempty
open sets. The closure $\overline{U}$ is open, by extremal disconnectedness, and
closed, so by the equivalent form of [connectedness](../properties/connected.md) by open
and closed sets it is $\emptyset$ or $X$. It contains the nonempty set $U$, so it
is $X$. If $V$ were disjoint from $U$, then $X \setminus V$ would be a closed set
containing $U$, so $X = \overline{U} \subseteq X \setminus V$ and $V$ would be
empty. So $U$ and $V$ meet. $\blacksquare$
