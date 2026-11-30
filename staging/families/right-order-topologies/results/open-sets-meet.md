---
name: Any two nonempty open sets meet
status: lean
lean: Topology.IsUpper.inter_nonempty_of_isOpen
order: 4
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. If $U, V \subseteq X$ are
nonempty open sets, then $U \cap V$ is nonempty.

## Proof

Since [the open sets form a chain](open-sets-chain.md), one of $U$ and $V$ contains the other, and
then $U \cap V$ is the smaller of the two, which is nonempty. $\blacksquare$
