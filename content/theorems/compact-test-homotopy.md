---
name: "Testing vanishing of a homotopy group on compact domains"
kind: general
concerns:
  properties: [aspherical, compact, locally-connected, metrizable]
status: lean
lean: TopologyByExample.CurveTests.Factors.homotopy
---
## Statement

Let $n\ge1$. Suppose $X$ passes the
[compact factorisation test](compact-test-iteration.md) for a class
$\mathcal C$ in which $\pi_n(Y,y)=0$ for every $Y\in\mathcal C$
and every $y\in Y$. Then $\pi_n(X,x)=0$ at every $x\in X$.

## Proof

The sphere $S^n=I^n/\partial I^n$ is a compact metrizable locally
connected space. Any map from this sphere into $Y\in\mathcal C$
pulls back to a cube map constant on the boundary. The latter contracts
relative to the boundary by hypothesis. The contraction descends to
the sphere since the quotient map times the identity of $I$ is a
compact-to-Hausdorff continuous surjection, hence a quotient map.

Each sphere map into $X$ is homotopic to a composite through some
$Y\in\mathcal C$, so contracts freely. A free contraction gives an
extension over the ball. Move the sphere along straight segments in
the ball to its basepoint and apply this extension. The resulting
contraction fixes the value at the basepoint and hence gives the
required based vanishing. $\blacksquare$
