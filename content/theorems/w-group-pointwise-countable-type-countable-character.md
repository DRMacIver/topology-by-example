---
name: 'Points of countable character meet every nonempty $G_\delta$ set in subspaces of W-groups of pointwise countable type'
kind: general
concerns: {properties: [pointwise-countable-type, embeds-in-w-group, first-countable, gdelta-points]}
status: lean
lean: TopologyByExample.Independence.wgroup_countable_points
---
## Statement

Suppose $X$ [embeds in a W-group](../properties/embeds-in-w-group.md) and has
[pointwise countable type](../properties/pointwise-countable-type.md).
Every nonempty $G_\delta$ subset of $X$ contains a point with a countable
local base in $X$.

## Proof

First suppose $X$ is $T_0$, hence completely regular Hausdorff. Let $S$ be
a nonempty $G_\delta$ set. It
[inherits pointwise countable type](pointwise-countable-type-gdelta-subspaces.md).
Thus it contains a nonempty compact set $K$ with countable outer base in
$S$. As $S$ is $T_1$, intersecting that base gives $K$, so $K$ is a
$G_\delta$ in $S$.

The subspace $K$ [is Corson compact](t2-compact-embeds-in-w-group-implies-corson-compact.md).
A [maximal support](compact-sigma-product-gdelta-point.md) supplies a
$G_\delta$ point of $K$. It is therefore a $G_\delta$ point of $S$, and
in turn of $X$. The
[countable character argument](pointwise-countable-type-gdelta-points-first-countable.md)
at this point gives the desired local base.

In general the Kolmogorov quotient still
[embeds in a W-group](kolmogorov-quotient-embeds-in-w-group.md) and has
[pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
Every open set in $X$ is the preimage of an open set in the quotient.
Thus $S$ is the preimage of a nonempty $G_\delta$ set there, and a countable
local base at the point just found pulls back to one at any representative. $\blacksquare$
