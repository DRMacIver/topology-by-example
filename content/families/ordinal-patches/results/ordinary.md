---
name: 'When the topology is unchanged'
order: 9
status: lean
lean: TopologyByExample.OrdinalPatches.System.ordinary_iff
---
## Statement

The topology of $X(K)$ is the ordinary topology of $\Omega$
if and only if every $K_\alpha$ is an ordinary neighbourhood
of $\alpha$.

## Proof

*From ordinary neighbourhoods.* At a point of an open set
in $X(K)$, the defining relative neighbourhood now contains
an ordinary neighbourhood. Hence the open set is ordinary open.

*From agreement of topologies.* Every [patch is open](patches.md)
in $X(K)$ and contains its own endpoint. $\blacksquare$
