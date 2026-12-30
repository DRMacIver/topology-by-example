---
name: Two criteria for a compact planar set to have connected complement
kind: general
concerns: {properties: [compact, contractible, simply-connected, locally-path-connected, connected]}
status: lean
lean: TopologyByExample.ChartWGroup.compact_complement
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of the plane.
If $K$ is [contractible](../properties/contractible.md), or if it
is both [locally path connected](../properties/locally-path-connected.md)
and [simply connected](../properties/simply-connected.md), then its
complement is [connected](../properties/connected.md).

## Proof

In either case every continuous map from $K$ to the unit circle has
a continuous real argument. In the first case this follows by lifting
a nullhomotopy through the exponential covering, and in the second
by the covering space lifting criterion.

The exterior of a large disk containing $K$ is connected, so if the
complement were disconnected it would have a bounded component $D$.
This component is open and its frontier lies in $K$. Choose $p\in D$.
The direction $(z-p)/|z-p|$ on $K$ has a continuous real argument.
Extend the restriction of this argument to $\partial D$ to a real
function on the whole plane by Tietze’s theorem. Exponentiate this extension on
$\overline D$ and use the direction map off $D$.

These two rules agree on $\partial D$, giving a continuous map from
the plane to the circle. On any sufficiently large circle around $p$
it has winding number one. Yet that restriction must be nullhomotopic
since it extends over the disk. This is a contradiction. $\blacksquare$
