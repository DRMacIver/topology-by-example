---
name: Separation on bounded initial segments
order: 4
status: lean
lean: TopologyByExample.LuzinLevels.segments
---
## Statement

In the [space of Luzin levels](../index.md), the segment
$D=\{x:r(x)\le\alpha\}$ is clopen for every $\alpha<\omega_1$.
For disjoint closed sets $H,K$ in the space, their traces on $D$
have disjoint open neighbourhoods.

## Proof

Every selected sequence at a point of $D$ stays in $D$, and at
a point outside $D$ both sequences eventually avoid $D$. Thus $D$
is clopen.

Enumerate the two selected sequences for each point of the countable
set $D$. Starting from $H,K$, keep two increasing disjoint closed
sets. For the next sequence with limit $x$, choose a side such that
$x$ is outside the opposite closed set. Adjoin $x$ and all terms
outside that opposite set to the chosen side. The opposite set
misses a tail. Thus the addition is compact, being the limit and
the range of a convergent sequence with the omitted terms replaced
by $x$. It is closed since the space is [Hausdorff](../t2.md).

Take the union on each side and intersect with $D$. These two
disjoint sets contain the respective traces. They are open because
each selected sequence at a point of $D$ has a tail on the side
assigned to that point. $\blacksquare$
