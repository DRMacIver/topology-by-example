---
name: Countable sets are closed and discrete
status: lean
lean: TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable
order: 1
---
## Statement

Let $A$ be a countable subset of $X$. Then $A$ is closed in the fortissimo space on
$X \cup \{p\}$, and discrete as a subspace.

## Proof

The complement of $A$ contains $p$ and has the countable complement $A$, so it is open, and $A$ is
closed. For $a \in A$ the singleton $\{a\}$ is open and meets $A$ in $\{a\}$, so every point of $A$
is isolated in $A$. $\blacksquare$
