---
value: true
status: lean
lean: TopologyByExample.EndFan.contractible
---
First send each pendant vertex to its incident edge, then send each
such edge and its pendant vertex to the corresponding spine vertex.
Both maps preserve incidence in the sense that the image of an edge
specialises to the image of either endpoint. They also send each tail
into itself, so they are continuous. Consecutive maps, starting with the
identity, are pointwise related by specialisation in one direction.
If $f(x)$ specialises to $g(x)$ for each $x$, use $f$ for $t<1$ and
$g$ at $t=1$, reversing time as needed.

Order the remaining points as
$\cdots<v_n<e_n<v_{n+1}<\cdots<\infty$.
Move a threshold along the spine, visiting $v_n$ at time $n$ and
$e_n$ throughout $(n,n+1)$. Send each point to the larger of itself
and the threshold. At time $-\infty$ use the identity, and at
$+\infty$ send everything to $\infty$. The extended time interval
is homeomorphic to $[0,1]$.

For a fixed point the motion is continuous. At an integer crossing,
both adjacent edges are in the neighbourhood of the vertex, and
towards $+\infty$ the threshold eventually stays in each tail.
At every time the image of an incident edge still specialises to
the image of its vertex. Thus any open set containing the moving
vertex for an interval of times also contains the images of its
whole spine neighbourhood for those times. This gives joint
continuity at finite levels. At the end it follows because no
point ever leaves a tail it has entered. $\blacksquare$
