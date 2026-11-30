---
name: Any two nonempty open sets meet
status: lean
lean: TopologyByExample.CofiniteNat.nonempty_inter
order: 1
---
## Statement

If $U, V \subseteq \mathbb{N}$ are nonempty open sets, then $U \cap V$ is
nonempty.

## Proof

The complement of $U \cap V$ is the union of the finite complements of $U$ and
$V$, so it is finite, and $U \cap V$ is infinite. $\blacksquare$
