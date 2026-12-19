---
name: A wedge with a homogeneous summand that is not uniquely homogeneous is not rigid
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.homogeneous, arg1.uniquely-homogeneous, ~result.rigid]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.homogeneous, arg2.uniquely-homogeneous, ~result.rigid]
status: lean
lean: TopologyByExample.ClosedPointWedge.wedge_homogeneous_not_rigid
---
## Statement

Suppose $X$ and $Y$ have [closed points](../properties/has-closed-point.md), and $X$ is
[homogeneous](../properties/homogeneous.md) but not
[uniquely homogeneous](../properties/uniquely-homogeneous.md). Then the
[closed-point wedge](../operators/wedge.md) $X \vee Y$ is not [rigid](../properties/rigid.md). The same
holds with the roles of $X$ and $Y$ exchanged.

## Proof

Let $x_0$ be the point of $X$ at which the wedge is formed. Since $X$ is not uniquely homogeneous,
there are points $x, y$ and homeomorphisms $h_1 \ne h_2$ with $h_1(x) = h_2(x) = y$, so
$\psi = h_2^{-1} h_1$ is a homeomorphism other than the identity fixing $x$. By homogeneity there is a
homeomorphism $\gamma$ with $\gamma(x) = x_0$, and $\varphi = \gamma \psi \gamma^{-1}$ fixes $x_0$ and is
not the identity. Extending $\varphi$ by the identity on $Y$ gives a homeomorphism of $X \vee Y$ other
than the identity. $\blacksquare$
