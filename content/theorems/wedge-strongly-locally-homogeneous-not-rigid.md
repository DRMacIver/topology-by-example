---
name: Wedges with a strongly locally homogeneous summand are not rigid
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.strongly-locally-homogeneous, arg1.discrete, ~result.rigid]
exchange: true
status: lean
lean: TopologyByExample.ClosedPointWedge.not_rigidSpace_of_stronglyLocallyHomogeneous_left
lean_proof: "fun _ _ _ h ↦ by_contra fun hn ↦ TopologyByExample.ClosedPointWedge.not_rigidSpace_of_stronglyLocallyHomogeneous_left hn h"
---
## Statement

Let $X$ and $Y$ be spaces with [closed points](../properties/has-closed-point.md). If $X$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) and not
[discrete](../properties/discrete.md), then the [wedge](../operators/wedge.md) $X\vee Y$ is not
[rigid](../properties/rigid.md).

The same holds with the two summands exchanged.

## Proof

Let $x_0$ be the closed basepoint of $X$. We first find a point $x\ne x_0$ of $X$ that is not
isolated. As $X$ is not discrete, it has a point $u$ that is not isolated. If $u\ne x_0$ take $x=u$.
If $u=x_0$, choose an open set $U\ni x_0$ on which homeomorphisms of $X$ supported in $U$ act
transitively. It contains a point $x\ne x_0$, and some homeomorphism of $X$ takes $x_0$ to $x$. So
$x$ is not isolated.

The set $X\setminus\{x_0\}$ is an open neighbourhood of $x$. Strong local homogeneity gives an open
set $U$ with $x\in U\subseteq X\setminus\{x_0\}$ on which homeomorphisms of $X$ supported in $U$ act
transitively. Since $x$ is not isolated, $U$ has another point $x'$. Let $h$ be a homeomorphism of
$X$ with $h(x)=x'$ that is the identity off $U$. It fixes $x_0$. Together with the identity on $Y$
it induces a homeomorphism of $X\vee Y$, whose inverse is induced in the same way by $h^{-1}$. This
homeomorphism moves $x$.

Exchanging the two summands changes the wedge only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
