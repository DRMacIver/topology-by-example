---
name: 'Cut points of a locally connected Julia set'
status: lean
lean: TopologyByExample.hasCutPoint_juliaSet_iff
order: 6
when: [locally-connected]
---
## Statement

Suppose $J_c$ is locally connected. It has a cut point if and only if
it is not a Jordan curve.

## Proof

A Jordan curve remains connected after deletion of any one point.
In the other case the [filled set has a cut point](../../filled-quadratic-julia-sets/results/cuts.md),
given by a landing point $p$ on the boundary. Every interior point
can be joined to $J_c\setminus\{p\}$ by following a ray missing $p$ to
its first exit from the interior. Thus if $J_c\setminus\{p\}$ were
connected, $K_c\setminus\{p\}$ would be connected too. $\blacksquare$
