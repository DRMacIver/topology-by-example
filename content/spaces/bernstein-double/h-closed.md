---
value: true
status: lean
lean: TopologyByExample.BernsteinDouble.hClosed
---
## Proof

Points with distinct projections have disjoint neighbourhoods since
$K$ is Hausdorff. The two points over any $t\in B$ are separated
by the disjoint open sets $B_i=\{s_i:s\in B\}$ for $i=0,1$.

Given an open cover of the double, fix $i\in\{0,1\}$. For each $t\in K$
choose a cover member containing $t_i$ if $t\in B$ and $t_*$ otherwise.
It contains all $s_i$ for $s\in B$ in some open neighbourhood of $t$
in $K$. Finitely many such neighbourhoods cover $K$, so finitely
many of the chosen members cover $B_i$.

Doing this for both labels covers $B_0\cup B_1$. This set is dense
because every nonempty open set in $K$ contains a nondegenerate closed
interval and hence meets $B$. Thus the closures of the finitely many
chosen members cover the double. $\blacksquare$
