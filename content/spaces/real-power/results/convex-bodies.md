---
name: 'Convex bodies with part of the boundary included'
order: 32
status: lean
lean: TopologyByExample.Banach.between_interior_closure_homeomorph_realPower
---
## Statement

Let $W$ be a convex set with nonempty interior in a separable
infinite-dimensional real [Banach space](convex-model.md) $E$. If
$A$ is a countable intersection of open sets in $E$ and
$$
\operatorname{int} W\subseteq A\subseteq\overline W,
$$
then $A$ is homeomorphic to $\mathbb R^{\mathbb N}$.

## Proof

We put $A$ between two level sets of a convex function and then embed
it as a graph in a compact convex set.

*The function.* Take a dense sequence $(d_n)$ in $E$ starting with
$d_0=0$. By Hahn–Banach choose linear functionals $f_n$ of norm at most
$1$ with $f_n(d_n)=\lVert d_n\rVert$. Then
$\lVert x\rVert=\sup_n |f_n(x)|$, by approximating $x$ by the $d_n$.
Put
$$
Jx=(2^{-n} f_n(x))_{n\in\mathbb N},\qquad
p(x)=\sum_{n=0}^\infty
      \frac{2^{-n}\lVert x-d_n\rVert}{1+\lVert d_n\rVert}.
$$
The map $J$ is a continuous linear injection into the
[space of square-summable sequences](../../weak-hilbert-space/index.md)
with its **norm** topology. Bounded sets have images with compact closure,
since their tails tend uniformly to zero in norm and their finite projections
are bounded. The series converges uniformly on bounded sets. Its sum is
continuous and convex and dominates the norm by its first term.

The map $x\mapsto(Jx,p(x))$ is an embedding. Indeed, if $Jx_k\to Jx$,
each distance to $d_n$ at $x$ is at most its lower limit along $x_k$,
by the supremum formula. The same holds for the sum with any one term
omitted, by taking finite partial sums. Thus if also $p(x_k)\to p(x)$,
the omitted term converges to its value at $x$. Convergence of all the
distances implies $x_k\to x$ by the triangle inequality and density.

*Changing the body.* Fix $b>p(0)$. We can arrange that
$\{p<b\}\subseteq A\subseteq\{p\le b\}$. First translate an interior
point of $W$ to zero. The function
$q(x)=\inf\{t>0:x\in tW\}$ is nonnegative, positively homogeneous,
subadditive and continuous by the ball estimate in
[Keller’s theorem](../../hilbert-cube/results/compact-convex.md).
The interior of $W$ equals $\{q<1\}$. Indeed, contracting any point of
$W$ towards zero gives an interior point by convexity, and an interior
point can be stretched a little while remaining in $W$.
The closure of this interior is $\overline W$ by the same contraction.

Apply the homeomorphism $x\mapsto x/\sqrt{1+\lVert x\rVert^2}$ of $E$
onto its open unit ball, with inverse $y\mapsto y/\sqrt{1-\lVert y\rVert^2}$.
It takes the interior onto $\{y:q(y)^2+\lVert y\rVert^2<1\}$, a bounded
open convex neighbourhood of zero. Its image of $A$ lies between this
set and its closure in $E$. A radial homeomorphism of $E$ takes the
new open set onto $\{p<b\}$. As in Keller’s theorem, multiply each
nonzero vector by the ratio of the two gauges, taking the gauge of the
source first. Both gauges are bounded above and below by positive
multiples of the norm, so this and its inverse are continuous at zero.
The closure of $\{p<b\}$ is $\{p\le b\}$, by convexity and $p(0)<b$.
The transformed $A$ is still
[completely metrizable](../../../theorems/g-delta-completely-metrizable.md)
because the original $A$ was and only homeomorphisms were used.

*The compact model.* Put
$$
U=\{(x,t)\in E\times\mathbb R:p(x)<t<b\},\quad
L(x,t)=(Jx,t),\quad K=\overline{L(U)}.
$$
The set $U$ is nonempty, open, bounded and convex, so $K$ is compact
by the property of $J$ above. The graph over $A$ lies in $K$ and
misses $L(U)$. For $p(x)<b$ approach the graph from above, and for
$p(x)=b$ first approach $x$ along the segment from zero.

To apply the [compact model criterion](convex-model.md), we approximate
the identity of $K$ by maps to the graph. Use the maximum norm on the
product. For any $\varepsilon>0$, choose finitely many points of $U$
whose $L$-images are centres of open $\varepsilon/2$-balls covering $K$.
Average these points
with weights proportional to the positive parts of $\varepsilon/2$
minus the distances to their images. This gives a continuous map
$z\mapsto(x,t)$ into $U$ with $\lVert L(x,t)-z\rVert<\varepsilon/2$.

Choose a unit vector $v$ with $\lVert Jv\rVert<\varepsilon/(4b)$,
by annihilating sufficiently many initial functionals. Their common
kernel is nonzero by infinite dimension. Move $x$ along this ray until
$p(x+sv)=t$. There is a unique $s>0$ with this property, since the
continuous convex function of $s$ starts below $t$ and tends to infinity.
Moreover $s\le\lVert x\rVert+\lVert x+sv\rVert<2b$. The parameter
depends continuously on $(x,t)$, since the strict inequalities on
either side of the crossing persist under small changes. This move
changes the image by less than $\varepsilon/2$, keeps the height fixed
and lands on the graph over $\{p<b\}\subseteq A$. The criterion now
gives the required homeomorphism. $\blacksquare$
