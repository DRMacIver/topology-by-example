---
name: Neighbourhoods
status: lean
lean: TopologyByExample.StrongParallelLine.mem_nhds_iff
order: 2
---
## Statement

A set $S \subseteq X$ is a neighbourhood of a point $p \in B$ iff $S \supseteq V \cap B$ for some
open set $V$ of $D$ containing $p$, and a neighbourhood of a point $p \in A$ iff $S \supseteq V$ for
some open set $V$ of $D$ containing $p$.

## Proof

The open sets of $D$ together with $B$ form a subbase of $X$, so the finite intersections of them
form a base. Such an intersection containing $p$ is an open set $V$ of $D$ containing $p$ (the
intersection of the members other than $B$), intersected with $B$ when $B$ is among the members.
If $p \in A$, then $B$ is not among the members, so the intersection is $V$. If $p \in B$, then
$V \cap B$ is again such an intersection and lies inside $V$. So the neighbourhoods of $p \in A$
are the sets containing an open set of $D$ containing $p$, and those of $p \in B$ are the sets
containing $V \cap B$ for such a $V$. $\blacksquare$
