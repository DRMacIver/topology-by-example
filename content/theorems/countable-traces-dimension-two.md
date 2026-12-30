---
name: Covering dimension at most two from countable trace intersections
kind: general
concerns: {properties: [normal, finite-dimensional, embeddable-in-real-line]}
status: lean
lean: TopologyByExample.ChartDimension.CountableTraces.dimension
---
## Statement

Suppose $X$ is [normal](../properties/normal.md) and $p:X\to J$ is
continuous, with $J$ and every fibre of $p$ [embeddable in the real
line](../properties/embeddable-in-real-line.md). Call
$D(S)=\overline{p(S)}$, with closure in $J$, the *trace* of $S$.
If $D(A)\cap D(B)$ is countable for every pair of disjoint closed
sets $A,B$ in $X$, then $X$ has
[covering dimension](../properties/dim-at-most-one.md)
$\dim X\le 2$.

## Proof

Identify $J$ with a subspace of the real line. Choose a real coordinate
$q$ on each fibre giving an embedding there. These choices need no
continuity across fibres.

Take three pairs $(A_i,B_i)$ of disjoint closed sets, indexed by
$i=0,1,2$. Put $T=D(A_2)\cap D(B_2)$ and take a continuous real
function $f$ equal to zero on $A_0$ and one on $B_0$. The set of
abscissae where $f$ varies on the fibre is countable. Indeed each
such abscissa belongs to both traces of some pair of closed sets
$\{f\le r\}$ and $\{f\ge s\}$ with $r<s$ rational.

Choose a countable dense $H\subseteq\mathbb R$ avoiding these
exceptional abscissae. The values of $f$ on $p^{-1}(H)$ form a
countable set. So do its values on $p^{-1}(T)\cap q^{-1}(\mathbb Q)$,
since the pair of coordinates determines a point. Choose $t\in(0,1)$
outside both sets of values. The first partition $P=\{f=t\}$ then
projects into $\mathbb R\setminus H$, and each slice of $P$ over
$T$ embeds in the irrationals.

The closed subspace $Z=P\cap p^{-1}(T)$ is a countable union of closed
subspaces of covering dimension at most zero. Each slice has a clopen
basis and is Lindelöf, so it has covering dimension at most zero by
disjointifying a countable clopen refinement of any finite open cover.
By the [countable closed sum theorem](covering-dimension-countable-closed-sum.md),
$\dim Z\le 0$. Take a [second partition avoiding $Z$](partition-avoids-closed-set.md)
by using the identity map on $Z$.

Let $K$ be the intersection of the first two partitions.
The space $p(K)$ misses $H$, so intervals with endpoints in $H$
give it a clopen basis. It too is Lindelöf of covering dimension at
most zero. On $p(K)$ the restrictions of $D(A_2)$ and $D(B_2)$ are
disjoint closed sets since $p(K)$ misses $T$. Use the
[avoidance lemma](partition-avoids-closed-set.md) for the map
$p:K\to p(K)$ to find the last partition missing $K$. The three
partitions have empty intersection, proving the claim by the
[partition criterion](partitions-imply-covering-dimension.md). $\blacksquare$
