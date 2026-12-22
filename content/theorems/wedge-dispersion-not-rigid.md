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

Let $x_0$ be the point of $X$ at which the wedge is formed. The
[wedge](../operators/wedge.md) takes $x_0$ to be a closed dispersion point of $X$
whenever $X$ has one. Since $X$ is $T_1$, all its points are closed, and $X$ has
a dispersion point by hypothesis; so $x_0$ is a dispersion point of $X$.

It is the only one, because a connected $T_1$ space has at most one dispersion
point. To see this, suppose that $p \ne q$ are dispersion points of $X$. The set
$X \setminus \{q\}$ is open. It contains $p$, and it is not just $\{p\}$, since
$X \ne \{p, q\}$ (a two-point $T_1$ space is not connected). Being totally disconnected, it is therefore the union of two
disjoint non-empty relatively open sets $A \ni p$ and $B$, and these are open in
$X$. The closed set $X \setminus A = B \cup \{q\}$ is connected: of two disjoint
non-empty relatively clopen sets covering it, one misses $q$; that one is a
subset of $B$ which is closed in $X$ and also open in $X$, and it does not
contain $p$, contrary to the connectedness of $X$. So $B \cup \{q\}$ is a
connected set with at least two points that avoids $p$, contradicting the total
disconnectedness of $X \setminus \{p\}$.

A homeomorphism carries dispersion points to dispersion points, so every
self-homeomorphism of $X$ fixes $x_0$. As $X$ is not rigid, there is a
self-homeomorphism $\varphi \ne \mathrm{id}$, and $\varphi(x_0) = x_0$. The map
of $X \vee Y$ that is $\varphi$ on $X$ and the identity on $Y$ is well defined
and continuous, and so is the corresponding map built from $\varphi^{-1}$, which
is its inverse. So $X \vee Y$ has a self-homeomorphism other than the identity.
$\blacksquare$
