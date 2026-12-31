---
name: 'Baire spaces with all closed sets Gδ are quasi-regular'
kind: implication
hypotheses: [gdelta-space, baire]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.LineBridges.quasi_regular
---
## Statement

If [each closed set in $X$ is a $G_\delta$](../properties/gdelta-space.md)
and $X$ is [Baire](../properties/baire.md), then $X$ is [quasi-regular](../properties/quasi-regular.md).

## Proof

Take a nonempty open $U$. Write $X\setminus U=\bigcap_n W_n$
with each $W_n$ open. If all the $W_n$ were dense, the Baire
property would make their intersection dense, yet it misses
$U$. Thus some $W_n$ misses a nonempty open set $V$.
Now $\overline V\subseteq X\setminus W_n\subseteq U$.
$\blacksquare$
