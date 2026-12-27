---
name: Continuous injective circles and the compact Hausdorff test in ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [k3-space], spaces: [circle]}
status: lean
lean: TopologyByExample.RaySpace.noSimpleClosedCurve_iff
---
## Statement

A [ray space](../operators/ray-resolution.md) $R(X)$ is a
[$k_3$-space](../properties/k3-space.md) if and only if there
is no continuous injection of the [circle](../spaces/circle/index.md)
into it. No such injection can be an
[embedding](ray-space-no-embedded-circle.md).

## Proof

*Excluding an injection.* Suppose $R(X)$ is a $k_3$-space.
The [ascending chain criterion](ray-space-compact-tests.md)
gives a maximal label $p$ among the labels in the image of
any continuous map from the circle. Height on the ray at $p$,
extended by zero elsewhere, is continuous on this image.
Indeed, near points on this ray no higher label occurs, and
near any other point the bound in a basic neighbourhood makes
this coordinate arbitrarily small.

For an injection the resulting function on the circle takes
a positive value and cannot be constant, since each positive
value determines a single image point. A strictly intermediate
positive value is attained exactly once. Removing that point
disconnects the circle, a contradiction.

*Constructing an injection.* If the test fails, take a chain
$p_0<p_1<\cdots$. Put $a_n=1/(n+1)$. Map both endpoints of
$[0,1]$ to $(p_0,1)$, and on the intervening intervals put
$$
 \gamma(t)=(p_{n+1},a_n-t)
 \quad\text{for }a_{n+1}\leq t<a_n.
$$
This map is injective on $[0,1)$ since each interval uses its
own label and its height decreases strictly. At the right end
of each interval the height tends to zero, giving convergence
to the prescribed point on the next lower ray. At zero all
nearby interior points have labels strictly above $p_0$ and
their heights tend uniformly to zero. Thus the map is continuous
and descends to a continuous injection of the circle.
$\blacksquare$
