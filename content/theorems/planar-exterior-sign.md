---
name: 'The sign of a difference of lifted arguments'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Bearings.negative_of_joined
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md).
Take the [normalised arguments](planar-exterior-arguments.md) $L_p$
outside a connected open neighbourhood $W$ of $K$ contained in
the open unit neighbourhood of $K$. For $p,p'\in K$ put
$$
 g_{p,p'}(z)=|L_p(z)-L_{p'}(z)|-1/4.
$$
Suppose $E$ is a connected subset of the complement of $W$ containing
the normalising point $o$ and a point $z$. If $p$ and $p'$ can be
joined in $W\cap B(p,s)$ by a path and both $z$ and $o$ have distance
at least $s$ from $p$, then $g_{p,p'}(z)<0$.

## Proof

First, $g_{p,p'}(w)\ne0$ for $w\notin W$ satisfying
$|w-p|\ge |p-p'|$. The angle between $w-p$ and $w-p'$ is acute.
Indeed, the square of the difference of the vectors is at most
$|w-p|^2$, and $w-p'$ is nonzero. Thus the principal representative
of the difference of arguments has absolute value less than $1/4$.
In particular, at $o$ the normalisation puts the difference of
the two lifts strictly between $-1/2$ and $1/2$, so it equals the
principal representative. Hence $g_{p,p'}(o)<0$.

Take a path $\gamma$ in $W\cap B(p,s)$ from $p$ to $p'$. For
$w\in E$ let $D(w)$ be the total real change of argument of
$w-\gamma(t)$ along the path. This is continuous on $E$ and agrees
modulo one with $L_{p'}-L_p$. At $o$ and $z$, each vector along the
path makes an acute angle with the initial vector. The continuous
change starts at zero, so its absolute value stays below $1/4$.
In particular $D(o)=L_{p'}(o)-L_p(o)$. The difference between these
two real lifts is integer valued and continuous on the connected set
$E$, hence zero throughout. Evaluating at $z$ gives the assertion.
$\blacksquare$
