---
name: Retractions of a dendroid onto finite trees with small fibres
kind: general
concerns:
  properties: [compact, arc-connected, metrizable]
status: lean
lean: TopologyByExample.DendroidTrees.small_retraction
---
## Statement

For a [dendroid](dendroid-endpoints-exist.md) $X$ with any compatible
metric and any $\varepsilon>0$, there is a retraction onto a finite
tree in $X$ such that any two points with the same image are at
distance less than $\varepsilon$.

## Proof

Take a [cover with connected cores](dendroid-cover-cores.md)
$(P_i,D_i)$ of mesh less than $\varepsilon/4$. The union of the
cores is connected since their contact graph is that of a finite
closed cover of a connected space. Take one point of each core
and span them by a finite tree $T$ in this union, joining the
first point to the others by arcs. These arcs stay in the union by
hereditary unicoherence. Each successive arc meets the previous
union in an initial interval, so it adds at most one branch.
The tree may consist of a single point.

For $P_i$ use the target $K_i=T\cap\bigcup_{P_j\cap P_i\ne\varnothing} D_j$.
This is a nonempty subtree since all the cores in the union touch
$D_i$ and the intersection of two subcontinua of the dendroid is
connected or empty. Every point of $T\cap P_i$ lies in $K_i$.
For every $x\in X$ the targets corresponding to sets containing
$x$ have a common point. Choose any $P_j$ containing $x$ and
take the chosen point of $D_j$.

Extend the identity of $T$ to a map $r:X\to T$ satisfying
$r(P_i)\subseteq K_i$. First extend it over the intersections
of the most cover members, then over intersections of one fewer
member, continuing down to single members. On each nonempty such closed
intersection the prescribed target is a nonempty closed subtree,
the intersection of the corresponding $K_i$. The part already
defined there maps into that subtree. Distinct intersections at
the same stage overlap only where the map is already defined.

For this extension step any continuous map from a closed subset of a metric
space into a finite tree extends. To see this, remove one terminal
edge at a time. For the inductive step, assign continuous signed
distance from the attaching vertex, positive on the detached edge
and negative on the remaining tree away from that vertex. Extend
this real function by Tietze's theorem. Prescribe the attaching
vertex on the zero set and extend separately on the two closed
sides into the edge and the remaining tree by induction, using
Tietze for an interval. The extensions agree on the zero set.

Finally $x\in P_i$ and $r(x)$ lie in two intersecting members of
the cover, so $d(x,r(x))<\varepsilon/2$. Two points in the same
fibre are therefore less than $\varepsilon$ apart. $\blacksquare$
