---
name: Any two nonempty open sets meet
status: lean
lean: TopologyByExample.LeftRay.instIrreducibleSpace
order: 3
---
## Statement

The space $X$ is nonempty, and any two nonempty open subsets of $X$ meet.

## Proof

It contains $0$. A nonempty open set $U$ is a lower set containing some $a$, and
$0 \le a$, so $0 \in U$. Hence any two nonempty open sets contain $0$.
$\blacksquare$

More generally, by the theorem that
[in a lower set topology on a downward directed preorder any two nonempty open sets meet](../../../theorems/lower-set-irreducible.md),
the same holds for the open sets of any lower set topology in which any two elements
have a common lower bound.
