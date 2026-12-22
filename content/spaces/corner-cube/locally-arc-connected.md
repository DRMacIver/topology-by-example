---
value: true
status: lean
lean: TopologyByExample.CornerCube.locallyArcConnectedSpace
---
Away from $o$ use ordinary convex neighbourhoods missing $o$. At $o$
take any open neighbourhood $U$ missing $b$. Such neighbourhoods form
a basis since $\{b\}$ is closed.

Choose a countable $D\subseteq[0,1]$ witnessing thinness of the
complement of $U$ and fix $d\in[0,1]\setminus D$. Any $x\in U$ can be
joined inside $U$ to $(d,d,d)$ by a polygonal path parallel to the
coordinate axes. First move the first coordinate slightly to a value
outside $D$, then the second. This is possible since $U$ is ordinarily
open. Move the third coordinate to $d$, then the second and finally
the first. Throughout these last three steps at least two coordinates
stay outside $D$, so the path stays in $U$.

The resulting polygonal paths join any two distinct points of $U$ via
$(d,d,d)$. In the ordinary cube their union contains an arc joining
the points. Every ordinarily closed subset of this arc is compact,
thin and disjoint from $b$. Hence it misses some ordinary neighbourhood
of $b$ and is closed in the modified cube. The arc therefore retains its
ordinary topology. $\blacksquare$
