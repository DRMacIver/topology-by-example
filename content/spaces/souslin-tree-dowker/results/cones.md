---
name: Strict cones are clopen
status: lean
lean: TopologyByExample.SouslinDowker.Point.clopen_cone
---
## Statement

The strict cone $C_s$ is clopen for each node $s$.

## Proof

The cone requirement makes $C_s$ open. At points of height at most that
of $s$ the basic sets stay at or below that height. Every other point
outside $C_s$ lies in a disjoint open cone rooted at the same level as $s$. $\blacksquare$
