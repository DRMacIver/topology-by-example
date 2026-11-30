---
name: In a cofinite topology on an infinite set any two nonempty open sets meet
kind: general
status: lean
lean: TopologyByExample.CofiniteTopology.nonempty_inter
---
## Statement

Let $X$ be an infinite set with the cofinite topology, whose open sets are
$\emptyset$ and the sets with finite complement. Then any two nonempty open sets
$U, V \subseteq X$ meet.

## Proof

The complements of $U$ and $V$ are finite, so the complement of $U \cap V$, their
union, is finite. Since $X$ is infinite, $U \cap V$ is not empty. $\blacksquare$
