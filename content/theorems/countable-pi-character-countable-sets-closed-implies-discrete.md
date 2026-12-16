---
name: Countable π-character and closed countable sets imply discreteness
kind: implication
hypotheses: [countable-pi-character, countable-sets-closed]
conclusion: discrete
status: lean
lean: TopologyByExample.CountablePiCharacter.discrete
---
## Statement

A space with [countable $\pi$-character](../properties/countable-pi-character.md) in which
[all countable sets are closed](../properties/countable-sets-closed.md)
is [discrete](../properties/discrete.md).

## Proof

Suppose $x$ is nonisolated and take a countable local $\pi$-base at $x$.
From each member choose a point different from $x$, possible since
$\{x\}$ is not open. The set $A$ of chosen points is countable, misses
$x$ and meets every neighbourhood of $x$. This contradicts closedness of $A$, so
all points are isolated. $\blacksquare$
