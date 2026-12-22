---
value: true
status: lean
lean: TopologyByExample.IncidenceStar.contractible
---
## Proof

Let $f$ fix $c$ and each $e_r$, and send $v_r$ to $e_r$.
The map is continuous since the inverse image of an open set
contains every edge incident to a vertex in that inverse image.

Every open set containing $x$ contains $f(x)$, and every open set
containing $c$ also contains $f(x)$. Thus the homotopy taking $x$
to $x$ at time zero, to $f(x)$ at all intermediate times and to
$c$ at time one is continuous. $\blacksquare$
