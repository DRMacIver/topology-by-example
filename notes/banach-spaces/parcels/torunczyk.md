# Banach spaces of arbitrary density

The classification and projection statements below passed targeted Lean
checks. The starting point for the argument is H. Toruńczyk,
[Characterizing Hilbert space topology](https://doi.org/10.4064/fm-111-3-247-262),
*Fundamenta Mathematicae* **111** (1981), 247–262. See pp. 249–253,
especially Theorem 1.5 and Proposition 2.1. We specialize the shrinking
argument to real Banach spaces and give the required approximations
directly.

## A common model

Let $X,Y$ be infinite-dimensional Banach spaces of the same density.
Write $F=c_0(\mathbb N,X\times Y)$, $B$ for its closed unit ball, and
$S$ for its unit sphere. Reindexing the coordinates gives linear
isomorphisms $X\times F\cong F\cong Y\times F$. The weight of either
product is the common density, by approximation with finite sequences.

The pair $(B,S)$ is homeomorphic to $(F\times F,F\times\{0\})$.
First write the ball as a half-space with the sphere as its boundary.
Over the positive half-line use a path of linear isomorphisms
$F\to F\times F$ tending pointwise to $v\mapsto(v,0)$ at height zero.
Split a sequence into even and odd coordinates, then move the split
successively past each initial segment. Three shears interpolate each
signed exchange, with uniform bounds for both maps and inverses. These
bounds prove continuity of the inverse at height zero. The remaining
factor consists of $F\times(0,\infty)$ together with the origin. It is
homeomorphic to $F$ by sending $(v,t)$ to the vector of length
$\|v\|+t$ in direction $e(v/t)$, where $e:F\to S$ is a homeomorphism.

It remains to approximate projection $p:X\times B\to X$ arbitrarily
closely by homeomorphisms. The same argument for $Y$ finishes the
comparison.

## Approximation

Closeness is measured in an arbitrary open neighbourhood of the
diagonal of the target. Suppose we can successively approximate a
continuous map between complete metric spaces by maps in the same
class whose inverse images of sufficiently small neighbourhoods have
diameter below a prescribed positive bound. Perturbations small enough
on the target preserve each bound. Choose the successive error
allowances to decrease geometrically and to preserve every earlier
bound. The uniform limit is continuous, and lifts of converging
sequences are Cauchy. Thus the limit is a closed embedding. A uniform
limit of maps with dense range still has dense range, so in this case
it is a homeomorphism.

First apply this argument to all maps from a complete metric space of
weight at most the density of $X$ into $X$. At one scale take a locally
finite partition of unity on small sets with small images. Well-order
the indices in the initial ordinal of their cardinality. Perturb each
target representative $v_i$ off the closed span of its predecessors.
That span is proper by density, or finite-dimensional when the order
is countable. There is a constant $c_i\ge1$ such that
$|a|+\|b\|\le c_i\|a v_i+b\|$ for $b$ in the preceding span.
A continuous function $L\ge1$ majorizes the product of the constants
on the active indices at each point, by local finiteness.
For the barycentric map $g$, disjoint supports at $x,y$ imply
$2\le L(x)L(y)\|g(x)-g(y)\|$ by successively removing the greatest
index. Adjoin $L$ as a real coordinate and absorb the extra coordinates
with a homeomorphism close to projection. Nearby images then force
overlapping supports and hence small inverse images.

For the projection problem use the class of projections precomposed
by homeomorphisms. Bing's criterion reduces the construction to
shrinking the fibres over a neighbourhood of each point, by a
near-homeomorphism which moves the first coordinate as little as
prescribed. The required sizes of the images can vary throughout
$X\times B$.

## Shrinking the fibres

Use coordinates $(X\times\mathbb R^{\mathbb N})\times[0,1]$ for $X$
close to projection. The preceding approximation theorem embeds
$X\times F$ as a closed subset of the lower face with arbitrarily
small displacement in $X$. At height $s$ multiply the ball coordinate
by $R=\min(1,2s)$. If the resulting radius is $t$, the possible input
heights are exactly $[t/2,1]$. Rescale this interval to $[0,1]$.
This contracts each ball on the lower face to its centre, while allowing
continuous recovery of the original base point everywhere. Replace $2s$
in $R$ by $\max(2s,s+\delta/2)$ and adjust the rescaling to the new
interval of possible heights. For positive $\delta$ this gives a
homeomorphism and the change is confined to small radii. The parameter
can be chosen continuously in the horizontal variables by taking a
minimum of the allowed error over the height interval.

Straighten the closed copy of $X\times F$ at the centre onto the whole
boundary $X\times S$. In the pair coordinates, store the base point
in the extra copy of $F$ by a shear using the complemented inclusion
of $X$. Perform the prescribed horizontal movement by translations
scaled by a positive Lipschitz error function. A contraction gives the
inverse. A final shear uses a continuous extension from the closed copy
into $F\times F$. We obtain a near-homeomorphism $g$ with
$p=\rho\circ g$ for a continuous $\rho$, such that as $x$ tends
to $\rho(w)$ for a boundary point $w$, the whole image
$g(\{x\}\times B)$ tends uniformly to $w$.

Finally change the radius along every segment from a centre to a
boundary point. Let $K$ be the closed set of base points whose centres
go to the boundary. Choose nested open sets $P_n$ about $K$ with
$\overline{P_{n+1}}\subset P_n$ and intersection $K$. On each
segment choose nondecreasing continuous functions $u_n$ which vanish
on the inner half and outside $\rho^{-1}(P_n)$ and are one on a
neighbourhood of the boundary. Use the minimum of a continuous positive
test along the remaining part of the segment and truncate after
normalization. The next neighbourhood can be chosen small enough that
$u_n$ equals one on $g(P_{n+1}\times B)$.

Use a small continuous step size $b(w)>0$ on the boundary. With
$c_n=\min(1,nb(w))$, set $u=\sum_n(c_{n+1}-c_n)u_n$. This is locally
a finite sum. Near any point outside $K$ there are at most two
successive undetermined terms, by the first index where the point
leaves the nested sets. The new radius at $(x,tv)$ is
$\alpha(x)t+(1-\alpha(x))u$, for a small positive continuous
$\alpha\le1$. This is strictly increasing, and its inverse varies
continuously by compactness of the interval. Away from the closure of
$P_0$ the images lie in the prescribed small central balls. Close to
$K$ the directions and heights are controlled by the uniform contraction
at each boundary point. The two-step error is made small by choosing
$b$ using the minimum tolerance along each segment. At $K$ continuity
after contraction suffices. This proves the shrinking criterion.

## Countable products

Near-homeomorphisms cancel on the right. From the square projection
and $X\times Y\cong X$ one deduces that projection away from $Y$ is
a near-homeomorphism. For countably many such projections, encode
successively longer prefixes in the base coordinate, taking each
additional coordinate by an arbitrarily close approximation to
projection. Long enough prefixes determine the original point up to
any given entourage of the product uniformity. The closed embedding
limit argument therefore applies again. This proves the countable
product result for a family of possibly different nonempty complete
metric spaces whose individual projections are near-homeomorphisms.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
