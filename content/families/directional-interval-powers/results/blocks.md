---
name: 'A basis of blocks'
status: lean
lean: TopologyByExample.DirectionalInterval.Block.refine_open
order: 2
---
## Statement

Every open neighbourhood of a point of the three-labelled real line
contains a block about that point.

## Proof

The set $D[a,b]$ is open. At its endpoints the sectors point
inwards and at its other points one can stay between $a$ and $b$.

Take a basic neighbourhood in the given open set. At $L(t)$ use
$D[a,t]$ for $a<t$ sufficiently close to $t$. At $R(t)$ use
$D[t,b]$ for $b>t$ sufficiently close to $t$. At $O(t)$ choose
$a<t<b$ inside the interval of levels of the neighbourhood and
intersect $D[a,b]$ with the sector of $O(t)$. This removes just
$L(t)$ and $R(t)$, leaving an open block. $\blacksquare$
