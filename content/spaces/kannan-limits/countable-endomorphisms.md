---
value: true
status: lean
lean: TopologyByExample.KannanLimits.countableMaps
---
Write $X=K_0\cup K_1$. Each copy has its original topology as a subspace.
An open set of $K_0$ is open in $X$, and adjoining $K_0$ to any open set
of $K_1$ gives an open subset of $X$. Define $q:X\to K$ by identifying
$K_0$ with $K$ and sending all of $K_1$ to $+\infty$. This map is
continuous because the roots $r_n$ converge to $+\infty$ in $K_0$.

For a continuous $h:K\to X$, the map $q\circ h$ is
[constant or the identity](../kannan-rajagopalan-hart/countable-endomorphisms.md).
In the identity case $h$ is prescribed except at $+\infty$. In the
constant case its image lies in a single fibre of $q$. The only
nonsingleton fibre is the union of $K_1$ and the positive end of $K_0$.
The end is isolated within this fibre and is [closed](t1.md), so
[connectedness of $K$](../kannan-rajagopalan-hart/connected.md)
forces the image into one of the two parts. There are only countably many
continuous maps into $K_1$ from $K$, by the same rigidity argument.

Thus there are countably many choices for $h$. A continuous self-map
of $X$ is determined by two such choices, one on each copy.
$\blacksquare$
