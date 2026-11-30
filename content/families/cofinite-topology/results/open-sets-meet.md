---
name: Any two nonempty open sets meet
status: lean
lean: TopologyByExample.CofiniteTopology.nonempty_inter
when: [infinite]
order: 1
---
## Statement

Let $X$ be infinite. If $U, V \subseteq X$ are nonempty open sets, then
$U \cap V$ is nonempty.

## Proof

The complements of $U$ and $V$ are finite, so the complement of $U \cap V$, which
is their union, is finite. Since $X$ is infinite, $U \cap V$ is not empty.
$\blacksquare$
