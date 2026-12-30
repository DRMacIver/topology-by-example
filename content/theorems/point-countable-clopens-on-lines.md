---
name: Point-countable clopen families on nonseparable ordered spaces
kind: general
concerns: {properties: [linearly-orderable, hereditarily-lindelof, zero-dimensional, separable]}
status: lean
lean: TopologyByExample.PrefixLayers.regions
---
## Statement

A non[separable](../properties/separable.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[zero-dimensional](../properties/zero-dimensional.md)
[linearly orderable](../properties/linearly-orderable.md) space $K$ admits a family $(V_i)_{i<\omega_1}$ of
nonempty clopen sets such that every point belongs to at most
countably many $V_i$.

## Proof

Recursively choose $x_i$ outside the closure of its predecessors.
This is possible by nonseparability. Choose an open convex
neighbourhood $U_i$ of $x_i$ missing the earlier points and a clopen
$V_i$ with $x_i\in V_i\subseteq U_i$.

Fix $y$. For indices with $y\in U_i$ and $x_i\le y$, the $x_i$ are
strictly increasing. Indeed, if $i<j$ and $x_j\le x_i\le y$, convexity
puts $x_i$ in $U_j$. Take the union of the open initial rays ending
at these $x_i$. By hereditary Lindelöfness countably many give the
same union. If the indices were uncountable, there would be two beyond
every selected index. The first of the two points lies in the second
ray and in none of the selected rays. This is impossible. The reversed
order handles $x_i\ge y$. $\blacksquare$
