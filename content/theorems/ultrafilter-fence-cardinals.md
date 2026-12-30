---
name: Connected anticompact fixed-point spaces of every infinite cardinality
kind: general
concerns: {properties: [t0, t1, connected, anticompact, fixed-point-property, strongly-paracompact, has-cut-point]}
status: lean
lean: TopologyByExample.FenceArms.spectrum
---
## Statement

For every infinite cardinal $\kappa$ there is a
[connected](../properties/connected.md) [$T_0$](../properties/t0.md)
space of cardinality $\kappa$ with a [cut point](../properties/has-cut-point.md)
which is [anticompact](../properties/anticompact.md),
[strongly paracompact](../properties/strongly-paracompact.md) and
has the [fixed-point property](../properties/fixed-point-property.md).
It fails [$T_1$](../properties/t1.md).

## Proof

Take [one fence per index](ultrafilter-fence-arms.md) for a set
of size $\kappa$, using a free ultrafilter on the natural numbers.
The additional point and countable arms give
$\kappa\cdot\aleph_0+1=\kappa$ points.

[Principal open sets](ultrafilter-fence-arms.md) distinguish arm points from the extra point
and from one another, since the fence order is antisymmetric.
An even point cannot be separated from its adjacent odd point
by an open set containing the former and missing the latter.
This proves the two separation assertions.

We have [anticompactness](ultrafilter-fence-anticompact.md),
[strong paracompactness](ultrafilter-fence-star-finite.md) and
[the fixed-point property](ultrafilter-fence-fixed-points.md).
A separation would yield a fixed-point-free map constant on
each part with its value in the other part. Deleting $p$ does
give a separation, since the arms are open. $\blacksquare$
