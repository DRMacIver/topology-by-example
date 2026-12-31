---
name: A cubical wall from a finite cover of a frontier
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Collar.descend
---
## Statement

Let $W\subseteq\mathbb R^3$ be open with compact closure and
$a\in W$ have all coordinates irrational. Let $O$ be open with
$a\notin O$. In $O$ take finitely many closed coordinate boxes
$P_i$ with rational endpoints and positive widths, all lower
and upper levels together distinct on each axis.

Let $A$ be a reflexive symmetric graph on the indices such that
adjacent boxes meet. Suppose every [cocycle on the graph has a
potential](cubical-wall-boxes.md). Let $D_i$ be open subsets of
the interiors of the respective $P_i$ satisfying the following
conditions.

* The $D_i$ cover the frontier of $W$, and $D_i\cap D_j\ne\varnothing$
  implies that $i,j$ are adjacent in $A$.
* Whenever $P_i$ meets the frontier of $W$, the set $D_i$ is
  nonempty and $P_i\subseteq\bigcup_j D_j$.

Then $O$ contains an [odd cubical wall](cubical-wall-double-cover.md)
for $a$.

## Proof

*Separating the boxes into sheets.* Let $B$ be the graph of
all intersecting pairs of boxes. Enlarge the boxes slightly
to open sets $U_i$ in $O$ with the same intersection graph.
This is possible by compactness and finiteness. Consider graphs
$A\subseteq C\subseteq B$ in which adjacency is transitive
within each clique of $B$. Start with $C=B$.

For such $C$ take one copy of each $U_i$, identifying points
with the same coordinates exactly when their indices are adjacent
in $C$. This is an equivalence relation by transitivity at
common points. To give the resulting space a metric, put
$m_j(x)=\operatorname{dist}(x,\mathbb R^3\setminus U_j)$. Realise
the copy of $U_i$ by the points
$$
\bigl(x,(b_j)_j\bigr),\qquad
b_j=\begin{cases}m_j(x)&i,j\text{ adjacent in }C,\\0&\text{otherwise}.\end{cases}
$$

At a common coordinate $x$, adjacent indices have the same tags
by transitivity, and nonadjacent ones differ in the tag of the
first index. Chart $i$ is the open set $b_i>0$, and the coordinate
projection is an isometry on it for the maximum norm since each
$m_j$ is $1$-Lipschitz. Thus the charts meet the hypotheses of
the [box construction](cubical-wall-boxes.md) concerning the
metric and overlaps. Adjacent boxes have intersecting interiors
since their face levels are distinct.

*Removing edges.* If some cocycle $c$ on $C$ has no potential,
its restriction to $A$ still has one, say $p$. Make a second
space of charts with indices $(i,s)$ for $s\in\mathbb F_2$,
using $U_i$ twice. Identify the charts $(i,s),(j,t)$ over their
overlap if $i,j$ are adjacent in $C$ and $s+t=c_{ij}$. This
again defines consistent identifications by the cocycle equation.
Use the same metric construction. The involution adding one to
each sheet index is free. Forgetting the sheet index gives a
continuous coordinate-preserving map whose fibres are pairs
interchanged by this involution.

Keep only chart $(i,p_i)$ for each $i$. Its graph $C'$ contains
$A$ and omits at least one edge of $C$, since $p$ is not a
potential on $C$. Adjacency in $C'$ is still transitive on each
clique of $B$, by transitivity for $C$ followed by the cocycle
equation. The space for $C'$ embeds as the union of these charts
in the doubled space, since the coordinate maps agree on all
overlaps and the charts are open.

Repeat until every cocycle on the current graph has a potential.
Only finitely many edges can be removed. If this last space
contains an odd wall, it maps injectively to an odd wall in the
preceding doubled space. The [two-sheeted descent](cubical-wall-double-cover.md)
then gives an odd wall in the preceding space. Repeating returns
to $B$, whose space maps injectively by coordinates into $O$.

*Lifts over the frontier.* In the last space take $M$ to be the
union of the lifted boxes. Each connected component of its
frontier is a cubical wall of Euler characteristic two by the
box construction. We show that every $x\in\partial W$ has
exactly one lift in $M$, and this lift is interior.

For each box $P_i$ meeting $\partial W$, the sets $P_i\cap D_j$
cover $P_i$. On each nonempty such set ask whether $i,j$ are
adjacent in the last graph. The answer agrees on overlaps.
Indeed there the two labels $j,k$ are adjacent in $A$, and
$i,j,k$ form a clique of $B$. Since $P_i$ is connected, the
answer is constant, hence affirmative by $D_i\ne\varnothing$.
Now take any $j$ with $x\in D_j$. Every lift of $x$ in $M$
must agree with its lift in chart $j$, which is interior since
$D_j\subseteq\operatorname{int}P_j$.

*Counting along the ray.* Write $n(x)$ for the number of lifts
in $M$ modulo two. Each fibre is finite. Around a given $x$
take disjoint chart neighbourhoods of its lifts in $M$. For
points close enough to $x$ there are no other lifts in $M$,
by compactness of the part outside the neighbourhoods. Thus
$n$ is locally constant away from the projection of $\partial M$,
and equals one near $\partial W$.

Along the upward vertical ray from $a$, consider the bit
$$
\mathbf 1_W(x)\bigl(1+n(x)\bigr).
$$
It is zero near $\partial W$. At a meeting with a projected
boundary face inside $W$ it changes value. Indeed only the
third axis can be active, and the box level determines a unique
chart there, so precisely one boundary lift crosses and all other
lifts are interior. These crossings are finite by compactness and
local isolation. The bit is locally constant elsewhere on the
ray. It starts at one since $a$ misses all boxes and ends at
zero since $W$ is bounded. There are therefore an odd number
of crossings over $W$. No point of $\partial M$ projects to
$\partial W$, so its components meeting the inverse image of
$W$ lie wholly there. At least one is odd, as required.
$\blacksquare$
