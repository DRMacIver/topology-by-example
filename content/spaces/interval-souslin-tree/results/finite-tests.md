---
name: Preserving finitely many bits on a cone
status: lean
lean: TopologyByExample.ProjectiveTree.Data.force_bits
order: 10
---
## Statement

Let $x$ be a node and let $F$ be a finite set of coordinates
with prescribed binary answers agreeing with $x$ at all coordinates
of $F$ below $h(x)$. Some extension $s$ of $x$ has the property that
the codes of all extensions of $s$ give the prescribed answers.

## Proof

Process the coordinates in increasing order. If the current node
already extends beyond a coordinate, its answer there is fixed.
To reach the next undetermined coordinate $\xi$, extend the
current node to height $\xi$ by normality of the tree. Take the
immediate successor corresponding to the desired bit. All later
extensions retain this answer. $\blacksquare$
