---
name: Inverting a homeomorphism given by finitely many affine formulas
kind: general
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.Rules.inverse
---
## Statement

Let $X$ and $Y$ be finite-dimensional real normed spaces of the
same dimension. If a homeomorphism $h\colon X\to Y$ is given by
[finitely many affine formulas](finite-affine-shear.md), then so
is $h^{-1}$.

## Proof

Each formula whose linear part is singular has image in a proper
affine subspace of $Y$. These finitely many subspaces are closed
with empty interior, so their union has dense complement.
At every point of this complement, $h^{-1}$ agrees with the
inverse of one of the remaining formulas. Each such inverse is
affine by equality of the dimensions. Since the set where $h^{-1}$
agrees with at least one of these finitely many continuous maps
is closed, it is all of $Y$. $\blacksquare$
