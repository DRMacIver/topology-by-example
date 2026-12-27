---
name: 'Approximating dense linear maps by homeomorphisms'
kind: general
concerns:
  spaces: [real-power]
status: lean
lean: TopologyByExample.Banach.isNearHomeomorphism_of_denseRange
---
## Statement

Let $T:E\to F$ be a continuous linear map with dense range between
separable infinite-dimensional real
[Banach spaces](../spaces/real-power/results/convex-model.md).
For each open neighbourhood $U$ of the diagonal in $F\times F$ there
is a homeomorphism $h:E\to F$ with $(Tx,h(x))\in U$ for all $x\in E$.

## Proof

Use the maximum norm on $F\times F$. Let $r(y)$ be a quarter of the
distance from $(y,y)$ to the complement of $U$, taking $r=1$ if
$U=F\times F$. It is positive and
$|r(y)-r(z)|\le\lVert y-z\rVert/4$. Consider the open set
$$
D=\{(x,y)\in E\times F:\lVert Tx-y\rVert<r(y)\}.
$$
We identify $D$ with a product in two ways and approximate each
projection separately.

*Coordinates over $y$.* The possible $x$ form a nonempty open convex
set, by density and linearity. Choose a continuous centre $s(y)$ in
each such set. As in the
[compact model construction](../spaces/real-power/results/convex-model.md),
local constant choices are possible by openness, and one averages
them on a locally finite open refinement by
[paracompactness](metrizable-implies-paracompact.md).
Translate by $-s(y)$ in each fibre.

*Coordinates over $x$.* Centre the possible $y$ at $Tx$. After this
translation, a vector $v$ in the closure of the family at parameter $x$
satisfies $\lVert v\rVert\le r(Tx+v)$. For $0<t<1$ the vector $tv$
satisfies the strict inequality, by the bound on the variation of $r$
if $v\ne0$, and by positivity if $v=0$. The same strict contraction
property holds in the preceding family, since the non-strict inequality
there becomes strict on taking a proper convex combination with the
centre.

*Straightening the fibres.* Write $D_z$ for either translated fibre,
with parameter $z$, and put $p_z(v)=\inf\{a>0:v/a\in D_z\}$. These
numbers are finite since each fibre is open about zero. For $a>0$,
$p_z(v)<a$ exactly when $v/a\in D_z$, by openness and contraction.
This is open in $(z,v)$. If $p_z(v)>a$, choose $a<b<p_z(v)$. The
pair $(z,v/b)$ is outside the closure of the translated family, since
otherwise contraction would give $p_z(v)\le b$. Thus nearby pairs have
gauge at least $b$. This proves joint continuity, including where
$p_z(v)=0$. By positive homogeneity the map $v\mapsto v/(1+p_z(v))$
takes the entire vector space homeomorphically onto $D_z$, with
inverse $w\mapsto w/(1-p_z(w))$.

*Approximating the projections.* Each projection of $D$ is therefore
a product projection in suitable coordinates. Since
[both factors are homeomorphic to the countable power of the line](../spaces/real-power/results/banach-spaces.md),
the [projection theorem](../spaces/real-power/results/projection.md)
gives homeomorphisms $a:D\to E$ and $b:D\to F$ with
$$
\lVert Ta(x,y)-Tx\rVert<r(Tx),\qquad
\lVert b(x,y)-y\rVert<r(y).
$$
Indeed these strict inequalities specify open neighbourhoods of the
respective diagonals. Since $\lVert Tx-y\rVert<r(y)$, we have
$r(Tx)\le 5r(y)/4$. Thus $Ta(x,y)$ and $b(x,y)$ are both within
$3r(y)$ of $y$, so their pair belongs to $U$. Take $h=b\circ a^{-1}$.
$\blacksquare$
