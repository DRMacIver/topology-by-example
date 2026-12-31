---
value: true
status: lean
lean: instance
---
## Proof

For distinct points $x,y$, write $x\to y$ when every open set
containing $y$ also contains $x$. The only arrows are
$$
v_n\to e_n\quad\text{and}\quad v_{n+1}\to e_n.
$$
Indeed, the least neighbourhood of an edge contains exactly the edge
and its two endpoints. Each vertex is isolated, and the intersection
of the tip neighbourhoods contains only the tip.

Every homeomorphism preserves these arrows. The vertex $v_0$ is
the only point with just one outgoing arrow, so it is fixed and
its target $e_0$ is fixed too. Once $v_n$ and $e_n$ are fixed,
$v_{n+1}$ is determined as the other source of an arrow to $e_n$,
and $e_{n+1}$ as the other target of an arrow from $v_{n+1}$.
This fixes the whole ray, leaving the tip as the only remaining point.
$\blacksquare$
