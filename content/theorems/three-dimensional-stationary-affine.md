---
name: A small homeomorphism with stationary isolated fixed points in dimension three
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.stationary_affine
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which
every point is the image of the origin under an open embedding
$\mathbb R^3\to X$, called a chart. For every $\varepsilon>0$
there is an isotopy $J_t$ from the identity with
$d(J_1(x),x)<\varepsilon$ for all $x$, such that the following hold.

* The fixed set of $J_1$ is a finite set $e(S)$ in a single chart
  $e$. Each point of $e(S)$ is fixed throughout the isotopy.
* For each $z\in S$ there is a linear map $A_z$ of $\mathbb R^3$
  such that, for $y$ near $z$,
  $$
    J_1(e(y))=e\bigl(z+A_z(y-z)\bigr).
  $$

## Proof

Choose $0<\delta\le\varepsilon$ such that every ball of radius
$\delta$ lies in some chart, by the Lebesgue number lemma. Use
the [generic coincidence theorem](manifold-generic-coincidences.md)
with the identity as the prescribed map. We obtain an isotopy
$F_t$ moving all points less than $\delta/3$ at all times,
with $K=\operatorname{Fix}(F_1)$ covered by finite families
of disjoint open chart boxes of arbitrarily small diameter.
Choose $F$ so close to the stationary isotopy that its
[fixed germs can be localised](three-dimensional-small-fixed-germs.md).

The fixed set is compact and totally disconnected, since any
two distinct points belong to different boxes of a sufficiently
fine cover. A closed coordinate segment of positive length is
perfect. By [placement in a perfect set](manifold-placement-perfect-set.md)
some homeomorphism takes $K$ into such a segment. Composing its
inverse with the chart gives a chart $e$ in which $K$ lies on
a coordinate line.

Use [isolation on a line](manifold-isolation-on-a-line.md)
to obtain isotopies $P_t,Q_t$, each moving all points by less
than $\delta/3$ at all times, so that $Q_1 F_1 P_1$ has finite
fixed set and is affine there in $e$. The composite $Q_t F_t P_t$
moves every point less than $\delta$, by the triangle inequality.
Thus every track lies in a chart. The [finite stationarity
theorem](stationary-finite-isotopy.md) gives an isotopy with
the very same end map that is stationary on its fixed set.
$\blacksquare$
