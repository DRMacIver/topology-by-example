---
name: Monotonically normal spaces have the shrinking property
kind: implication
hypotheses: [monotonically-normal]
conclusion: shrinking
status: lean
lean: TopologyByExample.MonotoneCover.shrinking
cross_ids:
  pi-base: [T000805]
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
space has the [shrinking property](../properties/shrinking.md).

## Proof

Let $(U_i)$ be an indexed open cover. We induct on the cardinality of
the index set. Finite covers admit shrinkings by normality. For an
infinite cover well-order the indices by their initial ordinal. On any
closed set covered by fewer of the $U_i$ we can therefore find closed
pieces inside those members covering the set. Indeed, add its complement
to each member of the smaller cover, shrink, then intersect the closures
with the closed set.

Write $r(x)$ for the least index covering $x$. Starting with
$W(x,0)=U_{r(x)}$, obtain $W(x,n+1)$ by applying the monotone normality
operator at $x$ to $W(x,n)$ and intersecting with $W(x,n)$. We use two
facts. If $W(x,n+1)$ meets $W(y,m+1)$, then $x\in W(y,m)$ or
$y\in W(x,n)$. Also $\overline{W(x,1)}\subseteq U_{r(x)}$, by applying
the operator outside $U_{r(x)}$ to the complement of $\{x\}$.

**One step.** Fix $j$ and an index-valued function $f$ with
$f(y)\le f(x)$ whenever $y\in W(x,j)$. During this step write
$V(x,n)=W(x,j+n)$. We seek closed sets $G_i\subseteq U_i$ so that for
every $x$ there is a depth $n$ at which the ranks $f(y)$ for
$x\in V(y,n)$ and $y\notin\bigcup_i G_i$ are bounded.

Say that a set $S$ of centers supports $x$
if for every $n$ the ranks $f(y)$ with $y\in S$ and $x\in V(y,n)$
are unbounded in the sense that they exceed every prescribed index.
Write $B(S)$ for the points supported by $S$.

If $x\in B(S)$ and $x\in V(y,1)$ then $y\in B(S)$. Indeed take
$z\in S$ of arbitrarily high rank above $f(y)$ with $x\in V(z,n+1)$.
Crossing gives $y\in V(z,n)$ since $z\notin V(y,0)$. In particular
$B(S)$ is closed, as every point of its closure has a point of $B(S)$
in its first neighborhood.

Suppose $x$ belongs to the support of all centers, with assigned labels $r$
and ranks $f$. If $x$ is supported by centers whose labels form a set of
strictly smaller cardinality, their closed support is covered by those
cover members, so induction provides a closed shrinking there.

Otherwise enumerate all pairs $(i,n)$ of a rank bound and a depth by the
initial ordinal of the cover cardinality. For each pair choose a center
$y$ with $x\in V(y,n)$ and $f(y)>i$, requiring its label to differ from
all previously used labels. This is possible since the earlier labels
form a smaller set and therefore fail to support $x$ at some depth and
rank bound. Increase both requirements to include that depth and bound.
The selected centers still support $x$. Their first neighborhoods cover
their entire support, and the closures of those neighborhoods give a
closed shrinking since the labels are all distinct.

Well-order $A=B(X)$. For each $a\in A$ take the support $B_a=B(S_a)$
containing $a$ and closed pieces $F_{a,i}\subseteq U_i$ covering $B_a$
as above. Put
$$
O_a=\bigcup_{z\in B_a}V(z,1),\qquad
G_i=\bigcup_{a\in A}\left((B_a\cap F_{a,i})\setminus
\bigcup_{b<a}O_b\right).
$$
Each $G_i$ is closed. If $x\in\overline{G_i}$, any piece meeting
$V(x,1)$ has $x\in B_a$ by the preceding observation, hence
$x\in O_a$. Let $b$ be the first index with $x\in O_b$.
Only the piece indexed by $b$ can meet $V(x,1)\cap O_b$,
and that piece is closed.

For every $x$ the remaining centers reaching $x$ have bounded ranks
at some depth. This follows by definition for $x\notin A$. Otherwise
take the first $a$ with $x\in O_a$ and choose $z\in B_a$ with
$x\in V(z,1)$. Suppose $x\in V(y,2)$ and $f(y)>f(z)$.
Then $z\in V(y,1)$ by crossing, so $y\in B_a$.
If $y\in O_b$ for some $b<a$, choose $t\in B_b$ with $y\in V(t,1)$.
Since $x\in A$, choose $v$ of rank above both $f(y)$ and $f(t)$
with $x\in V(v,3)$. Crossing first at $x$, then at $y$, gives
$y\in V(v,2)$ and $t\in V(v,1)$. Thus $v\in B_b$, forcing
$x\in O_b$, a contradiction. Consequently $y$ belongs to some $G_i$,
leaving the bound $f(z)$ at depth two.

**Iteration.** Start with $f_0=r$. Apply the step at $j$ with $f=f_j$,
writing $G_{j,i}$ for the resulting pieces. Let $f_{j+1}(x)$ be the
least index at least $f_j(x)$ which bounds $f_j$ on the remaining
centers reaching $x$ at some depth. If $y\in W(x,j+1)$ then
$f_{j+1}(y)\le f_{j+1}(x)$. Indeed use one more than the witnessing
depth at $x$. A center reaching $y$ at that depth either reaches $x$
at the witnessing depth or belongs to $W(x,j)$, by crossing.

Expand the $G_{j,i}$ to open sets with closures inside $U_i$ and let
$R$ be the closed remainder. On $R$ use the iterated cuts from the
[proof for Dieudonné complete spaces](monotonically-normal-dieudonne-complete-implies-paracompact.md),
restricting centers and neighborhoods to $R$. Each $D_j(x)$ is bounded
by $f_j(x)$. This holds at zero, and at the next step any index in
$D_{j+1}(x)$ lies in $D_j(y)$ for a center $y\in R$ reaching $x$ at the
depth witnessing the bound used to define $f_{j+1}(x)$.

Consequently the disjoint layers argument there gives a locally finite
open refinement on $R$ of the increasing cover by the unions of the
$U_k$ for $k\le i$. Indeed $R$ is monotonically normal, and only
boundedness of the cuts, the crossing rule and the rank bound on the
initial neighborhoods are needed for that argument. Shrink the
refinement and take closures in $R$. Each resulting closed set is
covered by fewer than the original number of members, so apply induction
there. Uniting the resulting pieces for each original index preserves
closedness by local finiteness. This gives one more layer of closed
pieces which, together with the closures of the expansions, cover $X$.

**Combining the countably many layers.** For each family of closed
pieces $F_{n,i}\subseteq U_i$ choose open neighborhoods $V_{n,i}$
whose closures lie in $U_i$, by normality. Put $O_n=\bigcup_i V_{n,i}$.
For each $i$ take the union over $n$ of
$$
\overline{V_{n,i}}\setminus\bigcup_{k<n}O_k.
$$
The union is closed since every point has a neighborhood $O_k$ missing
all terms with $n>k$. These closed sets cover the space, as seen by
taking the first $O_k$ containing each point. Expanding them again by
normality gives the desired open shrinking.
$\blacksquare$
