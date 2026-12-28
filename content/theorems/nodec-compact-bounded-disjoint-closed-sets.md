---
name: Disjoint closed sets in compact-bounded nodec spaces
kind: general
concerns: {properties: [nodec, compact-bounded, hyperconnected]}
status: lean
lean: TopologyByExample.NodecSpace.no_disjoint_array
---
## Statement

In a [compact-bounded](../properties/compact-bounded.md)
[nodec](../properties/nodec.md) space $X$, no sequence of pairwise
disjoint closed sets can have each member contain a sequence of
pairwise disjoint nonempty open sets of $X$.

## Proof

Suppose $F_n$ are such closed sets, each containing disjoint nonempty
open sets $U_{n,i}$ for $i\in\mathbb N$. The whole family of open sets
is countable. Choose a compact set $K$ meeting them all.

For each fixed $n$ choose a point of $K$ in each $U_{n,i}$.
This sequence has a cluster point $x_n$ in the compact set $K\cap F_n$.
No [hyperconnected](../properties/hyperconnected.md) open set can
contain $x_n$, since it would meet at least two of the disjoint
open sets $U_{n,i}$. Yet [only finitely many points](nodec-compact-hyperconnected.md)
of $K$ lack such a neighbourhood, and the $x_n$ are distinct.
$\blacksquare$
