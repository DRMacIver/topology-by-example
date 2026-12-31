---
name: No continuous injection into a Hausdorff W-group
status: lean
lean: TopologyByExample.ChartWGroup.good_no_injection
order: 60
---
## Statement

There is no continuous injection of [Good’s Dowker manifold](../index.md)
into any [Hausdorff](../../../properties/t2.md) space $Y$ that
[embeds in a topological $W$-group](../../../properties/embeds-in-w-group.md).

## Proof

Write $X$ for the manifold and use the notation of its
[construction](../index.md). We first show that at every positive
ordinal $\alpha$ there is a point $p\in I_\alpha$ distinct from the
origin $o_\alpha$ which lies in the closure of the part of the strip
strictly to the left of $c_\alpha$.

In the stage $X_\alpha$ consider the vertical ray
$$
R=\{(c_\alpha,t):0<t<1\}\cup\{o_\alpha\}.
$$
Its parametrization by $(0,1]$ is continuous even at one, and height
is a continuous left inverse. Thus $R$ is a closed embedded ray.
Since $X_\alpha$ is a plane, $X_\alpha\setminus R$ is
[connected](../../../theorems/planar-ray-connected-complement.md).
It contains points on both sides of the longitude $c_\alpha$.
Consequently the relatively open part with $\pi_1<c_\alpha$ has a
boundary point $p$ in $X_\alpha\setminus R$. This point has longitude
$c_\alpha$ and must belong to $I_\alpha\setminus\{o_\alpha\}$.
Density of the strip in the open region $\{\pi_1<c_\alpha\}$ gives
the claimed approximation.

For any $b<c_\alpha$ and neighbourhoods $U$ of $p$ and $V$ of the
origin, all $(c_\alpha,t)$ with $t$ sufficiently near one lie in
the interior of $V$. Choose $(x,t)\in U$ with $b<x<c_\alpha$ and
$t$ that high, using continuity of longitude and height at $p$.
Now choose $z\in(b,c_\alpha)$ close enough to $c_\alpha$ that
$(z,t)\in V$. Both approximating points have the same height.

Let $f:X\to Y$ be continuous. Apply the
[equal-height pairs theorem](../../../theorems/w-group-equal-height-pairs.md)
to its restriction to the strip. The open long ray has a dense set
with countable initial segments, obtained by taking rational heights
in each ordinal block. Its ordinal cuts form a closed cofinal set.
Intersecting with the closed cofinal set given by the theorem gives
a club of indices $\alpha$. On each such cut, the approximations
just constructed give $f(p)=f(o_\alpha)$. Thus $f$ is not injective.

In fact the same club and the same pairs work for any one separable
family of maps $f_s$, continuous jointly in $s$ and the surface
point. Apply the theorem with the product of the height interval
and the parameter space as the separable factor. $\blacksquare$
