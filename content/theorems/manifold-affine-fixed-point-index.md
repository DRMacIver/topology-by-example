---
name: The local Lefschetz number at an isolated affine fixed point
kind: general
concerns: {properties: [compact, cw-complex, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.FiniteAffine.charge
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric
[CW-complex](../properties/cw-complex.md), $e\colon\mathbb R^{2+n}\to X$
an open embedding with $n\ge0$, and $f$ a homeomorphism of $X$.
Suppose the fixed set of $f$ is finite, lies in the chart, and
$f$ is affine in these coordinates near each fixed point.

For any [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
$I$ and every fixed point $p$,
$$
I(\{p\},f)\in\{-1,1\}.
$$

## Proof

Centre the chart at $p$. The local formula is a linear map $A$.
Both $A$ and $1-A$ are invertible, by injectivity and isolation
respectively. Call such a linear map regular.

*Changing the linear part.* If the segment joining $A$ to $B$
consists of maps with no nonzero fixed vector, we may replace
$A$ near zero by $B$ without changing $I(\{p\},f)$. Choose a
small ball of linearity. Interpolate along the segment with a
radial weight equal to one on the inner half of the ball and
zero at its boundary. Varying the weight from zero to its
final value gives a homotopy, so the total Lefschetz number
does not change. No new fixed point occurs in the ball. The
contribution on $X\setminus\{p\}$ is unchanged by locality,
so subtraction proves the assertion. At this step we can
use continuous maps even if $B$ is singular.

*Splitting off one coordinate.* We first use only segments of
regular maps. Write the space as $D\times\mathbb R$, with
$\dim D\ge1$, and put $v=(0,1)$. By adding an arbitrarily
small multiple of $(x,t)\mapsto(td,0)$ for a nonzero $d\in D$
if necessary, we can arrange that $Av$ is not parallel to $v$.
Regularity is open, so a sufficiently short segment suffices.

Then $u=(1-A)^{-1}v$ and $w=A^{-1}v$ both have nonzero
projection to $D$. Choose a linear functional $\varphi$ with
$$
\varphi(v)=1,\qquad \varphi(u)>0,\qquad \varphi(w)\ne0.
$$
Indeed one can add to the last coordinate any multiple of a
functional on $D$ nonzero on both projections. The inequality
selects a half-line of multiples and the last condition excludes
just one value.

Choose $\lambda=\pm1/2$ such that $\lambda\varphi(w)>0$ and set
$$
A_t=A+t(\lambda v-Av)\varphi,\qquad 0\le t\le1.
$$
Both $\det A_t/\det A$ and $\det(1-A_t)/\det(1-A)$ are affine
in $t$ by multilinearity. Their values at $t=1$ are respectively
$\lambda\varphi(w)$ and $(1-\lambda)\varphi(u)$, by factoring
out $A$ and $1-A$ and taking the determinant of a rank-one
perturbation of the identity. Both are positive. This segment
is regular and ends with $v$ an eigenvector of eigenvalue
$\lambda$. Thus $A_1(x,t)=(Bx,\ell(x)+\lambda t)$.
The block $B$ is regular, and scaling $\ell$ to zero preserves
regularity by the triangular form.

*Reduction to the axis.* Repeat, leaving just the first coordinate.
Its multiplier may be moved to $-1/2$, $1/2$ or $2$ within the
same component of $\mathbb R\setminus\{0,1\}$. In the negative
case reverse the first two signs simultaneously. On those two
coordinates join the block $P$ to $RP$ and then to $-P$ by
segments, with $R$ a quarter-turn. These blocks are invertible
since each is a positive multiple of a rotation times $P$,
and their maximum norms are at most $1/2$.

We have reached either a contraction, or a map expanding the first
coordinate by a factor of two and contracting the rest. The
contraction can be deformed linearly to zero. Its contribution
is one by comparison with the constant map to $p$.

In the second case deform the transverse block to zero, retaining
$(s,y)\mapsto(2s,0)$. Take a closed axis interval $[-a,a]$
inside the chart. Extend the first coordinate from a closed
chart ball containing this interval to a continuous real
function on $X$. Double it, clip the result to $[-a,a]$, and
map back along the axis. This map factors through an interval
and has Lefschetz number one. Its only fixed points are the two
endpoints and the centre. Near either endpoint the map is
constant and hence contributes one. At the centre the germ is
the one we seek, so its contribution is $1-1-1=-1$.
$\blacksquare$
