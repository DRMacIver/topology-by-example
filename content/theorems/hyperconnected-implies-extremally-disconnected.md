---
name: Hyperconnected spaces are extremally disconnected
kind: implication
hypotheses: [hyperconnected]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
cross_ids:
  pi-base: [T000096]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space is
[extremally disconnected](../properties/extremally-disconnected.md): the closure of every
open set is open.

## Proof

Let $X$ be hyperconnected and $U \subseteq X$ open. If $U$ is empty, so is its
closure, which is open. Otherwise let $x \in X$. Every open set containing $x$ is
nonempty, so it meets $U$; hence $x \in \overline{U}$. So $\overline{U} = X$, which
is open. $\blacksquare$
