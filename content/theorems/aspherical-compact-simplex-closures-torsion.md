---
name: Torsion in finite-dimensional aspherical spaces with compact simplex closures
kind: general
concerns:
  properties: [aspherical, finite-dimensional, locally-path-connected, semilocally-simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree
---
## Statement

Suppose $X$ is [aspherical](../properties/aspherical.md),
[finite-dimensional](../properties/finite-dimensional.md),
[locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If every singular simplex in $X$ has image with compact closure,
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix a basepoint and take its path component $Y$. Local path
connectedness makes $Y$ open and closed. It inherits all the
hypotheses. In particular a finite open cover of $Y$ extends to one
of $X$ by adding the complement, and closures of simplex images in
$Y$ agree with their closures in $X$.

The universal path cover of $Y$ exists by the local hypotheses.
Its total space is simply connected and has the same higher homotopy
groups as $Y$, so it is [acyclic](simply-connected-aspherical-implies-acyclic.md).
The fundamental group, up to passage to its opposite, acts freely on
this cover by deck transformations with quotient $Y$. The
[obstruction for acyclic coverings](acyclic-covering-dimension-torsion.md)
therefore rules out every nonidentity element of finite order. $\blacksquare$
