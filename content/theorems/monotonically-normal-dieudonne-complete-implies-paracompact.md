---
name: Dieudonné complete monotonically normal spaces are paracompact
kind: implication
hypotheses: [monotonically-normal, dieudonne-complete]
conclusion: paracompact
status: lean
lean: TopologyByExample.MonotoneCover.paracompact
references:
  - {source: mack-directed-covers, locator: Theorem 5, note: Reduction to well-ordered covers}
cross_ids:
  pi-base: [T000924]
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
[Dieudonné complete](../properties/dieudonne-complete.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Write $M(x,G)$ for the open neighborhood of $x$ given by monotone normality,
intersected with $G$. We use the crossing rule throughout. If $M(x,G)$ meets
$M(y,H)$, then $x\in H$ or $y\in G$.

**Bounding the centers of neighborhoods.**
For any open cover we can choose open neighborhoods $W_y$ so that at each $x$, the centers
$\{y:x\in W_y\}$ are covered by finitely many members of the given cover.
Call any set covered in this way small.
Take $V(y,0)$ a cover member
containing $y$ and set $V(y,n+1)=M(y,V(y,n))$. Write
$S_n(x)=\{y:x\in V(y,n)\}$.

If $S_n(y)$ is small, then $S_{n+1}(x)$ is small throughout $V(y,1)$.
Indeed each of its centers lies in $S_n(y)$ or in $V(y,0)$ by cross
membership. Thus for every such $y$ we can choose a level $k$ and
$W_y\subseteq V(y,k)$ on which $S_k$ is small. At a point $x$ in any
of these neighborhoods their centers all lie in $S_j(x)$ for the least
level $j$ used there.

For each remaining $y$, some proper filter contains all $S_n(y)$ and
the complement of every cover member, by the finite intersection property.
Well-order these filters and choose the first such $p_y$. No such filter
converges, so completeness gives for each $p$ open neighborhoods $E_p(z)$
such that every set in $p$ contains two points lying together in no
$E_p(z)$. Indeed take balls of a symmetric entourage whose square witnesses
the failure to be Cauchy and pass to interiors. Put
$P_y=E_{p_y}(y)\cap V(y,1)$ and $W_y=M(y,M(y,P_y))$.

Considering only these remaining centers, at a point $x$ in one of their neighborhoods, choose a center $y$
with $p_y$ least among those present. Take $a,b\in S_1(y)$ lying together
in no $E_{p_y}(z)$. If $x\in W_z$ with $z\notin V(y,0)$, then
$y\in M(z,P_z)$ by cross membership. In particular $y\in V(z,1)$, so
$S_{n+1}(y)\setminus V(z,0)\subseteq S_n(z)$ for every $n$. Thus $p_y$
also qualifies at $z$, forcing $p_z=p_y$. Now $y\in V(a,1)\cap V(b,1)$,
so unless $z$ lies in $V(a,0)\cup V(b,0)$, cross membership puts both
$a,b$ in $P_z$, a contradiction. These centers are therefore covered by
the three cover members at $y,a,b$.

**Ranks for an increasing cover.** Now take a well-ordered increasing open
cover $(U_i)$. We will find a refinement by countably many layers of
pairwise disjoint open sets. Define initial segments of its index set by
$$
D_0(x)=\{i:i\le r(x)\},\qquad
D_{j+1}(x)=\bigcap_n\bigcup_{x\in W(y,n)}D_j(y),
$$
where the union ranges over centers $y$, and the ranks and neighborhoods
are chosen as follows.

Let $r(x)$ be the first index covering $x$. Start with $W(x,0)=U_{r(x)}$.
At each step intersect the open neighborhood given by the monotone
normality operator on $W(x,n)$ with $W(x,n)$ and with a neighborhood
from the inverse star construction applied to the cover by $W(y,n)$.
Thus at every $x$ finitely many $W(y,n)$ cover all $z$ satisfying
$x\in W(z,n+1)$.

For each $j$, the cuts $D_j(y)$ are uniformly bounded as $y$ ranges over
$W(x,2j)$. This holds initially since $r(y)\le r(x)$ there. If
$y\in W(x,2j+2)$, every index in $D_{j+1}(y)$ belongs to $D_j(z)$ for
some $z$ with $y\in W(z,2j+2)$. By crossing, either $z\in W(x,2j+1)$
or $x\in W(z,2j+1)$. Hence $z$ lies in one of finitely many neighborhoods
at level $2j$ chosen independently of $y$. Use the largest of their
inductive bounds.

The cuts $D_j(x)$ increase in $j$ since $x\in W(x,n)$ for every $n$.
Moreover $x\in W(y,j)$ implies $D_j(x)\subseteq D_j(y)$. This is clear
at zero. For the induction step, let $x\in W(y,j+1)$ and $i\in D_{j+1}(x)$.
For each $n$ take $z$ with $x\in W(z,n+1)$ and $i\in D_j(z)$. Crossing
gives $y\in W(z,n)$ or $z\in W(y,j)$. In the second case $i\in D_j(y)$
by induction, so in either case we have a witness at level $n$ for $y$.

**Interleaving the cuts.** Put $B(x)=D_1(x)$ and $L(x)=\bigcup_jD_j(x)$.
The decreasing sequence of initial segments defining $B(x)$ stabilizes,
since their complements, once nonempty, have nonincreasing least elements.
Choose $n(x)\ge2$ such that $x\in W(z,n(x))$ implies $r(z)\in B(x)$.

Suppose $B(x)$ has no greatest member and $x\in W(y,n(x))$. We claim
$L(x)=L(y)$. For any $z$ with $x\in W(z,n(x))$ and any $m$ there is a
$w$ with
$$
x\in W(w,m+1),\qquad y,z\in W(w,m).
$$
Indeed take a rank in $B(x)$ strictly above both $r(y)$ and $r(z)$,
then a witness $w$ of at least that rank at depth $m+1$. Crossing gives
both remaining memberships, since $w$ cannot belong to $W(y,0)$ or $W(z,0)$.

It follows that $D_j(y)\subseteq D_{j+1}(x)$ by taking $z=y$ and
arbitrarily large $m\ge j$. Conversely, for $i\in D_{j+1}(x)$ take $z$
as above with $i\in D_j(z)$. Then $i\in D_j(w)$ for arbitrarily large
$m\ge j$, giving $i\in D_{j+1}(y)$. This proves the claim.

**Disjoint layers.** Separate the points according to $n=n(x)$ and
whether $B(x)$ has a greatest member.

* If the maximum is $i$, assign $x$ to $U_i$. Choose $z$ of rank $i$
  with $x\in W(z,n)$. In $W(x,n)\cap W(z,n)$ every point $y$ of this
  layer has the same maximum, since $B(y)\subseteq B(x)$ and $i\in B(y)$.
* Otherwise, for each realized $L$ fix one point $a$ with $L(a)=L$.
  Choose upper bounds $b_j(L)$ for $D_j(a)$. Assign $x$ to
  $U_{b_j(L(x))}$ for some $j$ with $r(x)\le b_j(L(x))$, using separate
  layers for different $j$. Every $y$ of this layer in $W(x,n)$ has
  $L(y)=L(x)$ by the claim applied at $y$.

Intersect these neighborhoods with the assigned cover members and apply
$M$ at each center. Within a layer the resulting neighborhoods for
distinct indices are disjoint by crossing. Unite those for the same
index.

**From disjoint layers to paracompactness.**
An open refinement in countably many pairwise disjoint layers suffices.
By countable paracompactness take a locally finite open refinement of
the cover by the unions of the layers, and shrink it using normality.
Each shrunken member has closure in one layer's union. Intersect it
with that layer's sets. These intersections are locally finite, since
near each point of the closure one set of the layer excludes all others.
Combining over all shrunken members preserves local finiteness, and
intersections assigned to the same original index may be united.

It suffices to treat increasing well-ordered covers. Indeed, argue by
induction on the cardinality of an open cover of a closed set $F$, asking
for a refinement open and locally finite in the ambient space. A finite
cover is already locally finite. Otherwise, well-order the cover by its
initial ordinal. For each index take the union of the sets up to and
including that index, together with the complement of $F$. Refine the
resulting increasing cover by a locally finite open cover, and shrink
it by normality. Each shrunken member's closure meets $F$ in a closed set
covered by strictly fewer original sets. Apply induction there and
intersect the resulting refinement with the shrunken member. Combining
these families preserves local finiteness since a neighborhood meets only
finitely many shrunken members and each corresponding family is locally
finite.
$\blacksquare$
