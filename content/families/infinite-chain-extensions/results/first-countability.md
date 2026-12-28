---
name: First countability
order: 19
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.firstCountable_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is first countable
if and only if $Z$ is first countable.

## Proof

*From $Z$ to $E$.* At each $y$ in the extension, pull back a countable neighbourhood
basis of $\pi(y)$ and intersect with $W_y$. The result is a
[neighbourhood basis](neighbourhoods.md).

*From $E$ to $Z$.* First countability
passes to the [subspace](kernel.md) $Z$. $\blacksquare$
