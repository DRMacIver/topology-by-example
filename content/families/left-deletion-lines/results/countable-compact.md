---
name: 'Compact subsets are countable'
order: 9
status: lean
lean: TopologyByExample.LeftDeletion.Line.compact_countable
---
## Statement

Every compact subset $K$ of $X_{\mathcal I}$ is countable.

## Proof

For each $x\in K$ choose a rational $q_x$ in a
[left gap](compact.md) $(a_x,x)$. If $x<y$ in $K$, then
$q_x<x\le a_y<q_y$. The assignment is injective. $\blacksquare$
