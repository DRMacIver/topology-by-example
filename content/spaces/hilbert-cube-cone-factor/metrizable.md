---
value: true
status: lean
lean: TopologyByExample.ConeSquare.Higman.metrizable
---
Write $k$ in its 84 barycentric coordinates and set $m(k)=\max_i k_i$.
The weights sum to one, so $m(k)>0$. The map
$$
[t,k,q]\longmapsto (tk/m(k),tq)
$$
into $I^{84}\times Q$ is continuous by the quotient topology. From
its first vector one recovers $t$ as the largest coordinate.
For $t>0$, dividing that vector by its coordinate sum recovers $k$
and dividing the second by $t$ recovers $q$. Hence the map is
injective and, by [compactness](compact.md), an embedding into a
metrizable space. $\blacksquare$
