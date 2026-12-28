---
name: Openness of the projection
order: 7
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.isOpenMap_proj
---
## Statement

If compact residuals are closed, the projection $\pi$ is open.

## Proof

The projection of $U\cup A$ is $U$ for $A=\varnothing$ and
$U\cup\{o\}$ otherwise. For an open set in the second case,
$R(U)$ is compact and thus closed. $\blacksquare$
