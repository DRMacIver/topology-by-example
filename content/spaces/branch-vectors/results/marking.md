---
name: Choosing the marked branches
status: lean
lean: TopologyByExample.BranchMarking.exists_good
---
## Statement

Write $C=\{0,1\}^{\mathbb N}$. The set $L\subseteq C$ of $\aleph_1$
marked branches can be chosen with the following property. For any
nonempty compact space $H$ and any sequence of continuous maps
$f_n:H\to C$, there is a point $p\in H$ at which each $f_n$ with
$f_n(p)\in L$ is locally constant.

## Proof

It suffices to find such a point for the coordinate projections on
each nonempty closed $K\subseteq C^{\mathbb N}$. Indeed, the joint
image of the $f_n$ is compact and hence closed in $C^{\mathbb N}$.
A preimage of a suitable point in the image works in $H$.

*Avoiding fewer than continuum many branches.* Fix such a $K$ and
$M\subseteq C$ of size less than $\mathfrak c$. We show that there is
a point in $K$ at which all coordinates with values in $M$ are locally
constant. Any isolated point works, so assume $K$ has none.

For each $n$, put
$$
E_n=\{(x,y)\in K^2:x_n=y_n\}.
$$
The boundary of $E_n$ is nowhere dense since $E_n$ is closed. There
is a set $A\subseteq K$ of cardinality $\mathfrak c$ such that every
ordered pair of distinct points of $A$ misses every one of these
boundaries.

To see this, start with $K$ and construct a binary tree of nonempty
relatively open sets, with the closures of the two children disjoint
and contained in their parent. At level $k>0$ first choose two disjoint
open subsets of each parent. In the product of all these subsets,
require that each ordered pair of distinct coordinates avoid the
first $k$ boundaries. Each requirement is open dense since the projection
onto those two coordinates is an open map into $K^2$. Finitely many
such requirements can be met together. Around the chosen points take
smaller open sets of diameter at most $2^{-k}$ in a compatible metric,
with closures inside the preliminary subsets and all the requirements
still met on the product of the closures. Each infinite branch gives
one point by compactness and shrinking diameters. These points give $A$.

If distinct $x,y\in A$ agree at $n$, then $(x,y)$ belongs to the
interior of $E_n$. Holding $y$ fixed shows that the $n$th projection is
locally constant at $x$. Hence for each $n$ and $d\in M$ at most one
point of $A$ has $n$th coordinate $d$ without local constancy there.
At most $\aleph_0\cdot |M|<\mathfrak c$ points are excluded.

*Choosing the marks.* List the nonempty closed subsets of $C^{\mathbb N}$
in $\mathfrak c$ stages, allowing repetitions. Each is the closure of a
sequence and there are only $\mathfrak c$ sequences. At each stage
apply the preceding argument to the current closed set with $M$ the
earlier marks. Reserve all the coordinates of the point obtained, so
that none can be marked subsequently. Choose a fresh mark outside all
reserved coordinates and all earlier marks. This is possible because
at every stage fewer than $\mathfrak c$ branches have been marked or
reserved, with only countably many added per stage.

Each chosen point has the required property for the full set of marks,
since any marked coordinate was marked before the point was chosen.
Retaining only $\aleph_1$ of the marks preserves the property.
$\blacksquare$
