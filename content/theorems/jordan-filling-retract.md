---
name: 'A circle retract from an unfilled Jordan curve'
kind: general
concerns: {properties: [trivial-first-homology, fixed-point-property]}
status: lean
lean: TopologyByExample.exists_sphere_retraction_of_not_fillsJordanCurves
---
## Statement

Say that $S\subseteq\mathbb C$ *fills its Jordan curves* if every
simple closed curve in $S$ has its bounded complementary domain in $S$.
If this fails then $S^1$ is a retract of $S$.

## Proof

Take a missing point $x$ inside such a curve. By Schoenflies, choose
plane coordinates $e$ in which $x=e(0)$ and the curve is $e(S^1)$.
The map
$$
 s\longmapsto e^{-1}(s)/|e^{-1}(s)|
$$
is continuous on $S$ and a left inverse to $e$ on the unit circle.

In particular every plane set with the fixed point property fills
its Jordan curves. Otherwise a fixed point free rotation on the
circle, composed with the projection and inclusion, gives a fixed
point free self-map. $\blacksquare$
