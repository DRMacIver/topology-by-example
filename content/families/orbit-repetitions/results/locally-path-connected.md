---
name: 'Local path connectedness'
status: lean
lean: TopologyByExample.OrbitRepetition.locallyPathConnected_iff
order: 16
---
## Statement

The space $R(X)$ is locally path connected if and only if $X$ is path
connected and locally path connected.

## Proof

*From the factor.* Refine the finitely many restrictions in a basic
neighbourhood to path connected open neighbourhoods. Each unrestricted
factor is path connected, so the [coordinate paths](path-connected.md)
join any pair of points inside the resulting box.

*To the factor.* A nonempty path connected open neighbourhood projects
onto $X$ in [some coordinate](free-coordinate.md). Thus $X$ is path
connected. To refine a neighbourhood of $a\in X$, pull it back under
$p_0$ and choose a path connected open neighbourhood inside it at a
preimage of $a$. Projecting back gives a path connected open
neighbourhood since $p_0$ is [open](projections.md) and continuous. $\blacksquare$
