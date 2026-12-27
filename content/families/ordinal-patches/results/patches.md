---
name: 'The topology on each patch'
order: 1
status: lean
lean: TopologyByExample.OrdinalPatches.System.patch_profile
---
## Statement

Each $K_\alpha$ is compact and clopen in $X(K)$, with precisely
its ordinary ordinal subspace topology.

## Proof

Every ordinary open set is open in $X(K)$.
For $x\in K_\alpha$, coherence gives an ordinary neighbourhood
of $x$ where $K_x$ agrees with $K_\alpha$. Thus $K_\alpha$ is
open in $X(K)$. For the same reason, if $U$ is open in $X(K)$
and $x\in U\cap K_\alpha$, then $U$ contains a relative ordinary
neighbourhood of $x$ in $K_\alpha$. This proves agreement of the
topologies. The patch remains compact and is therefore closed
in the [Hausdorff](../values/t2.md) space $X(K)$. $\blacksquare$
