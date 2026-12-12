---
name: Every nondiscrete Hausdorff door space is almost discrete
kind: implication
hypotheses:
- door
- t2
- ~discrete
conclusion: almost-discrete
status: lean
lean: TopologyByExample.DoorSpace.almostDiscrete
cross_ids:
  pi-base:
  - T000577
---
## Statement

Every nondiscrete Hausdorff door space is almost discrete.

## Proof

Since the space is nondiscrete there is at least one nonisolated point. Suppose that distinct nonisolated points $x,y$ have disjoint open neighbourhoods $U,V$, respectively. Put $A=\{x\}\cup(V\setminus\{y\})$. If $A$ is open then $U\cap A=\{x\}$ is open. If $A$ is closed then $V\setminus A=\{y\}$ is open. Both possibilities contradict the choice of the points. $\blacksquare$
