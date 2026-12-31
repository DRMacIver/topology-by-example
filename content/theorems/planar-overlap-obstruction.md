---
name: 'An obstruction on the frontier of an exterior region'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.obstruction
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
Take the [normalised arguments](planar-exterior-arguments.md)
$L_p$ outside a connected open neighbourhood $W$ with
$K\subseteq W\subseteq U_1$, where $U_t$ denotes the open
$t$-neighbourhood of $K$.

Let $E\subseteq\mathbb C\setminus W$ be closed with bounded complement.
Suppose the open sets $V_x\subseteq B(x,R)$ indexed by $x\in K$
cover the frontier $\partial E$. Then there are $x,y\in K$ and
$z\in \partial E\cap V_x\cap V_y$ such that
$$
 |L_{f(x)}(z)-L_{f(y)}(z)|\ge 1/4.
$$

## Proof

Write $b_p(z)$ for the argument of $z-p$ in turns modulo one and
$q\in K$ for the base point of the normalised arguments.

*The direction from $q$ cannot lift on $\partial E$.* Otherwise
extend this real lift continuously to the plane by the Tietze
extension theorem. Use its reduction modulo one on the complement
of $E$ and use $b_q$ on $E$. Since they agree on the frontier, this
defines a continuous circle map on the plane. It lifts on the simply
connected plane. Yet on a sufficiently large circle about $q$ it
agrees with $b_q$, whose argument increases by one turn.

*Small differences would give a lift.* Write $[u]$ for the principal
real representative of a turn $u$. On $V_x\cap\partial E$ the function
$$
 A(x)+[b_{f(x)}(z)-b_{f(x)}(x)]-L_{f(x)}(z)
$$
represents $b_q(z)$. The middle term has absolute value less than
$1/4$ and is continuous there. Indeed $|z-x|<R<|x-f(x)|$,
so the angle is acute.

If the stated overlap did not exist, on every overlap the two
representatives would differ in absolute value by less than one.
The difference of the $A$ terms is less than $1/4$ because
$|x-y|<2R$. Each correction contributes less than $1/4$, and the
difference of the $L$ terms contributes less than $1/4$ by assumption.
Since the difference is an integer, the representatives agree.
They glue over the relatively open cover of $\partial E$, contrary
to the first part. $\blacksquare$
