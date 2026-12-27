---
value: true
status: lean
lean: TopologyByExample.CantorTailFibres.semimetrizable
---
The [coarser metrizable topology](submetrizable.md) ensures the
$T_1$ condition. Fix a compatible metric on $C$. Index neighbourhoods
by pairs $(k,m)\in\mathbb N^2$. At $x\in C$ take $B(x,U,m)$ where
$U$ is the ball of radius $1/(k+1)$ about $x$. At $(y,j)$ take the
singleton together with all $x\in C$ whose chosen neighbourhood contains
$(y,j)$. This relation is symmetric, by symmetry of the metric and
the rule for the added points. The neighbourhoods form local bases.
At an added point one obtains the singleton as soon as $m>j$. $\blacksquare$
