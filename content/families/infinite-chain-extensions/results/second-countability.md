---
name: Second countability
order: 20
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.secondCountable_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is second countable
if and only if $Z$ is second countable.

## Proof

*From $Z$ to $E$.* Given a countable basis for $Z$, pull back its members and
intersect each with every $W_y$. There are only countably many
different $W_y$, and the resulting sets
[form a basis](neighbourhoods.md).

*From $E$ to $Z$.* Second countability
passes to the [subspace](kernel.md) $Z$. $\blacksquare$
