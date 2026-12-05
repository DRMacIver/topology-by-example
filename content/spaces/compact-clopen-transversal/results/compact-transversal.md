---
name: A proper compact Cantor clopen transversal
status: lean
lean: TopologyByExample.ClopenTransversalSeed.exists_compact_cantor_transversal
---
## Statement

There is a proper compact subset $K\subsetneq Z$ homeomorphic to the
middle-thirds Cantor set such that $U\cap K\ne\varnothing$ for every
nonempty clopen subset $U\subseteq Z$.

## Proof

Choose $q>q_0$ outside the countable set of input levels $(q_n)$ and define
$$s(c)=(c,F(c,q+g(c))),\qquad K=s(C).$$
The input graph misses every singular centre, so $s$ is continuous.
Strict increase of the completed vertical transformation places $s(c)$
outside every $B_n$ and strictly above $B_0$. Thus $s$ takes values in $Z$.
The first-coordinate projection is its inverse on $K$, making $K$ a
compact copy of $C$. It misses $M_0$, so is proper.

Let $f:Z\to\{0,1\}$ be continuous. At a coordinate outside all the
sets $\{b_{n,k}:k\in\mathbb N\}$, its restriction to the surviving
upper vertical fibre is constant. The crossing argument is as follows.
If two surviving points had different colours, take the closures of the
two generic colour classes in the upper domain, and restrict their
interface to the generic coordinates. This restricted interface is
Polish and is covered by the countably many closed completed rows $B_n$.
The Baire theorem gives a nonempty relatively open part of this generic
interface contained in one row. Over generic coordinates that row is a
single-valued continuous graph. The absence of any other interface in
a sufficiently small rectangle locks the colour on each vertical side
of the graph. Choose surviving sample points above and below it, of
opposite colours, and shrink the horizontal neighbourhood so that the
two resulting generic bands retain these colours. The row's dense jump
coordinates then give a jump midpoint between the bands. The left and
right limits at that jump place the retained midpoint in both colour
closures, contradicting continuity there.

Consequently $f(c,t)=f(s(c))$ at every surviving point with such a
coordinate. These points are dense in $Z$: the exceptional coordinates
are countable, surviving heights are dense at each remaining coordinate,
and boundary midpoints are approached from the exposed left side.
Both functions $f$ and $f\circ s\circ\pi$ are continuous, where
$\pi(c,t)=c$. Their equality therefore holds throughout $Z$.

For a nonempty clopen $U$, apply this equality to its binary indicator
and any $x\in U$. It gives $s(\pi(x))\in U\cap K$.
$\blacksquare$
