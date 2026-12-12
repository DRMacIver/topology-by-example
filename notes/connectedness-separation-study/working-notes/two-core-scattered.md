# Making scattered dispersion sets closed discrete

This is an informal strengthening of the [graph refinement](two-core-discrete-graph.md).
It preserves all connected subsets without a condition on the
closure of the marked set. It has not been formalized in Lean.

**Theorem.** Let $T$ be a countable scattered subspace of a Polish
space $Y$. There is a finer Polish topology on the same points
in which $T$ is closed discrete and the connected subsets are
exactly the original ones. Here scattered means that every
nonempty subset has a relatively isolated point.

Consequently the two-core question is equivalent to asking for
two disjoint **scattered** dispersion sets in a candidate. A
candidate is a nontrivial Polish biconnected space without a
dispersion point. Scattered subspaces of second-countable spaces
are countable, by assigning to each point a basic open isolating it
when it is removed in the scattered derivative. Such an open cannot
be used again. Apply the theorem twice. Scatteredness and closed
discreteness persist under further refinement, and biconnectedness,
dispersion sets and dispersion points are determined by the connected
subsets. The converse uses scatteredness of closed countable Polish
subspaces by Baire applied to the closure of any nonempty subset.

## Placing the supports

Assume $T$ nonempty. Write $r(t)$ for the ordinal at which $t$
is isolated in the successive remainders of $T$, deleting all
isolated points at successors and intersecting at limits. This
exhausts $T$ by scatteredness and countability. Each $t$ has a
neighbourhood containing no other marked point of rank at least
$r(t)$.

In a compatible metric schedule every $t$ infinitely often as
$t_j$, $j\ge 1$. At step $j$ choose an open ball $U_j$ about $t_j$
and a closed set $B_j$ containing its boundary in its interior.
Require both the closed ball and $B_j$ to lie within distance
$2^{-j}$ of $t_j$. Impose the following conditions.

* The boundaries $\partial U_j,\partial B_j$ miss $T$, and
  $B_j$ misses all marked points of rank at least $r(t_j)$.
* $B_j$ avoids all earlier boundaries of both kinds. It also
  avoids every earlier $B_i$ with $r(t_i)\le r(t_j)$.

Indeed the finitely many earlier closed obstacles miss $t_j$.
Work inside a small ball avoiding them and all other marked points
of at least its rank. Choose three strictly increasing positive
radii there missing the distances to $T$. Use the middle radius
for $U_j$ and the closed annulus from the first to the last for
$B_j$. Also choose a smaller closed annulus $D_j$ strictly
inside $B_j$ with the middle sphere in its interior. Choose
its end radii missing distances to $T$, and have all future
$B_k$ avoid $\partial D_j$ as well. Use a continuous radial
bump $b_j$ equal to one on the middle sphere and zero off the
interior of $D_j$.

Each point belongs to only finitely many $B_j$. In increasing
index order any supports containing a given point have strictly
decreasing ranks.

## The graph

In $\ell^2(T)$ use the standard unit vectors $e_t$ and set
$$
g_0=0,\qquad g_j=(1-b_j)g_{j-1}+b_j e_{t_j}.
$$
The continuous functions stabilize pointwise. Set $g$ to their
limit off $T$ and put $g(t)=e_t$ on $T$. In particular the whole
boundary of $U_j$ has final value $e_{t_j}$, and on $\partial D_j$
the final value is $g_{j-1}$. Neither boundary can be changed
later.

The graph off $T$ is $G_\delta$. In the product over the Polish
space $Y\setminus T$ its complement is the union over positive
integers $m,N$ of the closed sets defined by
$\|v-g_j(y)\|\ge 1/m$ for all $j\ge N$. The graph over $T$
is closed discrete in the full product by uniform separation.
Their union is $G_\delta$, hence Polish. Transfer the graph
topology back to $Y$ by the first projection.

## Checking arbitrary connected sets

Projection is continuous. For the converse let $M$ be any originally
connected set with at least two points and suppose a continuous
binary colouring of its graph takes both values. Write $c$ for the
induced colouring on $M$ and $S$ for the intersection of the two
colour closures in the original $M$. It is nonempty. Outside $S$
the colouring is locally constant.

No marked point is isolated in $S$. Indeed if $t$ were such a point,
work inside a neighbourhood punctured at $t$ on which $c$ is
continuous. Two sufficiently late balls for $t$ have surviving
boundaries coloured $c(t)$ by graph continuity. Choose the outer
closed ball inside the unpunctured neighbourhood, then an opposite
point inside the ball, then the inner closed ball inside the outer
open ball missing that point. In the open annulus between them
the opposite colour is a nonempty proper clopen in $M$, since its
closure misses $t$ and cannot touch the boundaries. This contradicts
connectedness. Thus every open set meeting $S$ meets $S\setminus T$,
by scatteredness. Also any surviving marked point can be approached
in $M$ by unmarked points of its colour. Use the boundaries for
that point, which meet $M$ at late steps by connectedness and
shrinking radii.

Fix $x\in S\setminus T$, and any open neighbourhood $O$ of $x$.
We show that some arbitrarily late support has interior meeting
$S\setminus T$ inside $O$. Choose $N$ arbitrarily large with $x$
in no later support. Since $g_N(x)=g(x)$, continuity of $g_N$ and
graph continuity give a neighbourhood $V\subseteq O$ of $x$ in
which every point of $M$ with $g=g_N$ has colour $c(x)$.

Take unmarked opposite points tending to $x$, using the preceding
approximation if needed. Eventually each lies in a first inner annulus
$D_j$ after $N$. These indices tend to infinity since the supports
are closed and miss $x$. Hence for a late choice the entire $D_j$
lies in $V$ by its diameter. Put
$$
L=D_j\setminus\bigcup_{N<i<j}D_i.
$$
This is relatively clopen in $D_j$ since $D_j$ misses all earlier
support boundaries. It is closed in $Y$ and its boundary lies in
$\partial D_j$. There $g=g_N$ on $L$, by the protected boundary
values and omission of the intermediate supports. Therefore all
points of $M$ on $\partial L$ have colour $c(x)$. The chosen
opposite point is inside $L$. If $S$ missed $L$, the opposite
colour in $M\cap L$ would be closed in $M$ and open there by
the boundary condition. This is impossible since it misses $x$.

In particular $S$ meets the interior of $B_j$, because the
entire inner annulus $D_j$ lies there. This is the reason for
keeping two sizes of annulus. The mixed point might be on
$\partial L$. By scatteredness as above the interior of $B_j$
meets $S\setminus T$ inside $O$.

Now take an index $j$ of least rank $r(t_j)$ among those with
$S\setminus T$ meeting the interior of $B_j$. Apply the preceding
argument at such a meeting point with $O$ that interior and
$N\ge j$. The later $B_k$ obtained intersects $B_j$, forcing
$r(t_k)<r(t_j)$. This contradicts minimality and completes the
proof. No completeness of $M$ or of its interface was used.

The construction does not address a countable marked set with
a crowded subspace. The rank comparison and the passage from
a mixed point to an unmarked one both use scatteredness.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
