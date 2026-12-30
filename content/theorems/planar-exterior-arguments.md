---
name: 'Normalised arguments outside a connected neighbourhood'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.bearings
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md).
Fix $q\in K$, take
$H>4$ with $K\subseteq B(0,H)$ and put $o=4H$. In particular
$|o-p|>\operatorname{diam}K+1$ for all $p\in K$.
Write $b_p(z)$ for the argument of $z-p$ in turns modulo one
and $U_t=\{z:\operatorname{dist}(z,K)<t\}$.

If $K\subseteq W\subseteq U_1$ with $W$ open and connected, there are
continuous functions $L_p:\mathbb C\to\mathbb R$, one for each $p\in K$,
such that
$$
 L_p(z)\equiv b_p(z)-b_q(z)\pmod 1\quad (z\notin W),
 \qquad |L_p(o)|<1/4.
$$

## Proof

Join $q$ to $p$ by a path in $W$. At any $z$ outside $W$, the change of
argument as the centre moves along this path gives a real lift of the
required difference. It varies continuously with $z$ by the
[path lifting argument](planar-argument-lift.md). The directions from
$o$ to $p$ and $q$ make an acute angle, since $|p-q|<|o-p|$.
Translate the lift by an integer to give its value at $o$ absolute
value less than a quarter turn. Extend it from the closed complement
of $W$ to the plane by the Tietze extension theorem.
$\blacksquare$
