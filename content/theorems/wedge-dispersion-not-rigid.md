---
name: A wedge with a non-rigid T1 summand that has a dispersion point is not rigid
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t1, ~arg1.has-dispersion-point, arg1.rigid, ~result.rigid]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.t1, ~arg2.has-dispersion-point, arg2.rigid, ~result.rigid]
status: lean
lean: TopologyByExample.ClosedPointWedge.wedge_dispersion_not_rigid
---
## Statement

Suppose $X$ and $Y$ have [closed points](../properties/has-closed-point.md), and $X$ is a
[$T_1$](../properties/t1.md) space with a [dispersion point](../properties/has-dispersion-point.md)
that is not [rigid](../properties/rigid.md). Then the [closed-point wedge](../operators/wedge.md)
$X \vee Y$ is not rigid. The same holds with the roles of $X$ and $Y$ exchanged.

## Proof

Let $x_0$ be the point of $X$ at which the wedge is formed. Since $X$ is $T_1$, its dispersion points
are closed, so $x_0$ is a dispersion point. A connected $T_1$ space with two dispersion points $p \ne q$
and at least two points cannot exist: $X \setminus \{q\}$ is open and is not a single point (otherwise
$\{p\}$ would be clopen), so, being totally disconnected, it splits into disjoint nonempty relatively
open sets $A \ni p$ and $B$. Then $X \setminus A = B \cup \{q\}$ is connected, since a relatively clopen
subset of it missing $q$ is clopen in $X$; it has two points and misses $p$, contradicting the choice
of $p$. Every homeomorphism carries dispersion points to dispersion points, so every homeomorphism of
$X$ fixes $x_0$. As $X$ is not rigid, it has a homeomorphism $\varphi \ne \mathrm{id}$ with
$\varphi(x_0) = x_0$. Extending $\varphi$ by the identity on $Y$ gives a homeomorphism of $X \vee Y$
other than the identity: it is continuous on the closed images of $X$ and of $Y$, which cover the
wedge and meet only in the glued point, where both definitions agree. $\blacksquare$
