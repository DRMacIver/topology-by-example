---
name: Every infinite subset is dense
status: lean
lean: TopologyByExample.CofiniteTopology.dense_of_infinite
order: 3
---
## Statement

Every infinite subset $A \subseteq X$ is dense.

## Proof

A nonempty open set $U$ misses only finitely many points of $X$, so it contains a
point of the infinite set $A$. Hence $A$ meets every nonempty open set.
$\blacksquare$
