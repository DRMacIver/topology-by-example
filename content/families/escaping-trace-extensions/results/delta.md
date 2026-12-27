---
name: 'Testing $G_\delta$ sets on the original space'
order: 27
status: lean
lean: TopologyByExample.EscapingTraces.Data.gdelta_iff
---
## Statement

Suppose [avoidance](avoidance.md) holds. A subset $S\subseteq Y$
is a $G_\delta$ in $Y$ if and only if $S\cap X$ is a $G_\delta$ in $X$.

## Proof

*Sufficiency.* The subspace $X$ is a [$G_\delta$ in $Y$](avoidance.md).
Writing $S\cap X$ as the intersection of $X$ and countably many
open sets of $Y$ shows that $S\cap X$ is a $G_\delta$ in $Y$.
So is [$S\setminus X$](outside.md). Their union is a $G_\delta$
by distributing unions over countable intersections.

*Necessity.* Restrict a $G_\delta$ representation to $X$. $\blacksquare$
