---
name: "Weak Hausdorff spaces of dimension at most one are aspherical"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.MonotoneLight.aspherical
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

Fix $n\ge 2$ and a map $f:I^n\to X$ taking the boundary of the cube
to a point $x$. The cube is contractible, so every circle-valued map
on it lifts to the real line by homotopy lifting. Apply the
[dendrite factorisation](dendrite-factorisation.md) to write $f=q\circ p$.

The boundary is connected, since its faces are connected and opposite
faces meet a common third face. Its image under $p$ lies in the totally
disconnected fibre $q^{-1}(x)$, so is a single point $y$. Thus $p$
represents a class in the $n$th homotopy group of the dendrite at $y$.
The dendrite is compact metrizable, hence separable and completely
metrizable. Local connectedness therefore gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Thus the dendrite is [contractible](no-circle-contraction.md) and the group is trivial.
Composing a nullhomotopy relative to the boundary with $q$ gives the
required based nullhomotopy of $f$. $\blacksquare$
