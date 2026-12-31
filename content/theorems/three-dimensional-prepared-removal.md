---
name: Reduction of fixed point removal in dimension three to a pair bounding a disk
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.PreparedRemoval.free
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric
[CW-complex](../properties/cw-complex.md) locally homeomorphic
to $\mathbb R^3$, with
[$\chi(X)=0$](../properties/euler-characteristic-zero.md).
Fix a nonnegative integer $N$.

Consider the following cancellation hypothesis on $X$. Take any
open set $O\subseteq X$ and any isotopy $J_t$ from the identity
fixed off $O$. Put $f=J_1$. Suppose that in coordinates given by
an open embedding $\mathbb R^3\to X$ the following conditions hold.

* The arc $C(s)=(s,0,0)$ for $0\le s\le1$ lies in $O$. Its ends
  $p,q$ are the only fixed points of $f$ there, with $f$ doubling
  near $p$ and halving near $q$ in coordinates centred at them.
* The image of $C$ and the disk between the arcs are in the
  [prepared position](three-dimensional-prepared-disk.md)
  with bound $N$. Thus the three conclusions there for $g$
  hold for $f$.

The hypothesis is that for every such choice there is an isotopy
$K_t$ from the identity fixed off $O$ with
$$
 \operatorname{Fix}(K_1 f)=\operatorname{Fix}(f)\setminus\{p,q\},
$$
and with $K_1$ equal to the identity on a neighbourhood of each
remaining fixed point.

If this hypothesis holds, the identity of $X$ is isotopic to a
homeomorphism without fixed points.

## Proof

Start with an [isotopy stationary on a finite fixed set](three-dimensional-stationary-affine.md)
whose final map is affine near every fixed point in a common
chart. If the set is empty, we are done. Otherwise distribute
the [Lefschetz number](lefschetz-finite-additivity.md) over the
fixed set. The sum is $\chi(X)=0$ by homotopy invariance, and
each [local number](manifold-affine-fixed-point-index.md) is
$-1$ or $1$. Among pairs of opposite signs take a closest pair
in the chart. No other fixed point lies on the open segment
between them, since it would give a closer pair of opposite signs.

Make an affine change of coordinates taking the negative and
positive points to $p$ and $q$, respectively. Use the
[source and sink normalisation](stationary-source-sink.md)
to give them the stated doubling and halving formulas. The
isotopy $F_t$ so obtained still fixes all the marked points
throughout. Let $O$ be the complement of all marks except $p,q$.

Take the [forward isotopy](three-dimensional-forward-isotopy.md)
$T_t$ in $O$, fixing $p,q$ with these same final germs and
carrying the arc forward at time one. The isotopy $T_t F_t^{-1}$
fixes both ends, and its final map is the identity near them.
By the [end collar theorem](three-dimensional-end-collars.md)
write $T_1 F_1^{-1}=G_1 D_1$, with both isotopies fixed off
$O$, with $G_t$ stationary near both ends and with $D_1 F_1$
retaining all fixed points and their germs.

Now $G_1 D_1 F_1=T_1$ and all these motions preserve $O$.
[Prepare the disk](three-dimensional-prepared-disk.md) for
$D_1 F_1$ using $G_t$. The resulting map is still the end of
an isotopy fixed off $O$. Apply the cancellation hypothesis.
The remaining fixed points are stationary throughout the composite
isotopy, and the final map retains its affine germs there.
Repeating the argument removes two points each time, so it ends
with none. $\blacksquare$

For $N\ge3$ one may assume in addition that
[no return to the disk starts or ends on its boundary](three-dimensional-boundary-removal.md).

The [construction by matching faces](closed-three-manifold-motion.md)
gives a fixed-point-free endpoint on $X$ without the cancellation
hypothesis. Cancelling two specified fixed points of a given map
with prescribed support is a separate local requirement.
