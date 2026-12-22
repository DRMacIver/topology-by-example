---
value: true
status: lean
lean: TopologyByExample.LiphamMultiplied.DoubledPortNaturals.biconnectedSpace
---
## Proof

The space $Y$ is connected, because it has the dense connected subspace $X$,
[a biconnected space](../amalgam-port-bouquet-discrete-naturals/biconnected.md).

Let $\rho \colon X \to A$ be the continuous map that is the identity on every
copy and sends $B$ to $a$. Its fibres are totally disconnected: the fibre over
$a$ is $B$, a fibre over a point of $D$ is one point, and the other fibres have
one point in each of the disjoint open sets $A_b \setminus P$. So
$f = \rho \circ \pi \colon Y \to A$ has totally disconnected fibres, and each
fibre over $D$ is a single point.

Hence a connected set $S \subseteq Y$ with at least two points has a connected
image $f(S)$ with at least two points. If $T$ is another such set, then
$f(S)$ and $f(T)$
[have a common point $e \in D$](../cantor-tree-metric-amalgam/biconnected.md),
and the point of $Y$ over $e$ lies in both $S$ and $T$. $\blacksquare$
