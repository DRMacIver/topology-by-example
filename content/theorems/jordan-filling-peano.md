---
name: 'Contractible supersets of the same diameter'
kind: general
concerns: {properties: [compact, locally-connected, contractible]}
status: lean
lean: TopologyByExample.FillsJordanCurves.exists_contractible_superset
---
## Statement

Suppose $S\subseteq\mathbb C$ [fills its Jordan curves](jordan-filling-retract.md).
Every nonempty compact connected locally connected $L\subseteq S$ lies
in a contractible compact subset of $S$ of diameter $\operatorname{diam} L$.

## Proof

Let $\widehat L$ be $L$ together with the bounded components of its
complement. Every added point is [surrounded by a Jordan curve in $L$](jordan-filling-surrounding.md),
so $\widehat L\subseteq S$. These components stay in the closed
convex hull of $L$, since a point outside that hull can escape to
infinity along a ray disjoint from $L$. Thus the diameter is unchanged.

The only component omitted is the open unbounded component. Hence
$\widehat L$ is compact with connected complement. The added components
meet $L$ in their closures, giving connectedness. They preserve local
connectedness by the nearest-point argument in the
[surrounding theorem](jordan-filling-surrounding.md).

Every such full, locally connected continuum is a retract of the plane.
For a singleton take a constant map. Otherwise the exterior Riemann map
extends continuously to the unit circle and one collapses each
external ray to its landing point, fixing $\widehat L$. The
[radial argument for the Mandelbrot set](../spaces/mandelbrot-set/results/retraction.md)
applies verbatim. Composing a contraction of the plane with this
retraction contracts $\widehat L$. $\blacksquare$
