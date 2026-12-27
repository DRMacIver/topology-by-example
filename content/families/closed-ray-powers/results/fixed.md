---
name: 'The fixed-point property and order completeness'
order: 27
status: lean
lean: TopologyByExample.RayPowers.fixed_iff
---
## Statement

The power $X$ has the [fixed-point property](../../../properties/fixed-point-property.md)
if and only if every subset of $A$, including $\varnothing$, has
a supremum in $A$.

## Proof

*Suprema give fixed points.* Every continuous $f\colon X\to X$
preserves the [specialisation order](specialisation.md). Take the
coordinatewise supremum $z$ of $P=\{x\mid x\le f(x)\}$. For each
$x\in P$ one has $x\le f(x)\le f(z)$, so $z\le f(z)$. Thus
$f(z)\in P$ by monotonicity, which gives $f(z)\le z$ as well.

*Fixed points force suprema.* The factor is a retract by a coordinate
projection with the constant functions as section. Thus any continuous
self-map of $A$ must have a fixed point. Every monotone self-map is
continuous for the closed-ray topology.

Suppose $S\subseteq A$ has no supremum. Its upper bounds form a final
segment without a least point. The complementary initial segment has
no greatest point, since each of its points is exceeded by a member of
$S$ and no member of $S$ can be an upper bound.

Well-order the initial segment. Send each $x$ in it to the first
point of the well-order strictly above $x$ in the original order.
This map is monotone. Indeed if $x<y$ in the original order and the
choice for $x$ is above $y$, it is also the first choice for $y$.
Otherwise the choice for $x$ is below the choice for $y$.
Apply the reversed construction on the final segment, moving each
point strictly down. These two maps combine to a monotone self-map
of $A$ without fixed points, a contradiction. $\blacksquare$
