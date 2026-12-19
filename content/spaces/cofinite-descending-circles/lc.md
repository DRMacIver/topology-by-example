---
value: true
status: lean
lean: TopologyByExample.CofiniteDescendingCircles.lc
---
The projection $q$ is continuous and open. Each basic open set projects
onto the full open set used to define it, since each fibre is infinite.
For every open $W\subseteq X$ and $b\in q[W]$, only finitely many labels
over $b$ are missing from $W$.

Take an open neighbourhood $W$ of $x$. Since the descending circles
are [$LC$](../descending-circles/lc.md), there is a neighbourhood
$V$ of $q(x)$ contracting in $q[W]$. Put $A=W\cap q^{-1}(V)$.
Composing the contraction with $q$ gives a homotopy
$[0,1]\times A\to q[W]$ from the projection to a constant.

Lift it to $W$, using the inclusion at time zero and a constant lift
at time one. At interior times give the image of each $(t,a)$ a
distinct label. Indeed, over each $b\in q[W]$ choose a natural number
$n_b$ different from the first natural number of every missing label.
For $a=(d,\ell)$ use the label obtained by prefixing $(n_b,d,t)$ to
$\ell$ when the projected value is $b$.

The lift is continuous. Its projection is continuous, and the inverse
image of each singleton is closed, being the union of two closed
endpoint fibres and at most one interior point. These conditions ensure
continuity on the stated basis. Thus $A$ contracts in $W$. $\blacksquare$
