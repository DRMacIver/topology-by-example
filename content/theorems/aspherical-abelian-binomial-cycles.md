---
name: Independent cycles of binomial ranks in aspherical spaces
kind: general
concerns:
  properties: [aspherical, path-connected, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.AveragedCones.binomial_cycles
---
## Statement

Let $X$ be a nonempty [path connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) space with
[finitely generated](../properties/finitely-generated-fundamental-group.md)
[abelian](../properties/abelian-fundamental-group.md) fundamental group $G$.

There are integers $r\ge 0$ and $m\ge 1$ such that in each positive
degree $n$ there are $\binom rn$ integral cycles whose homology classes
are linearly independent over $\mathbb Z$ and generate a subgroup
containing $mH_n(X;\mathbb Z)$. If $G$ is infinite then $r>0$,
and if $G$ is torsion-free one can take $m=1$.

## Proof

Use the [acyclic complex of path-marked simplices](aspherical-torsion-free-abelian-homology.md).
In each degree its basis carries a free action of $G$. For a subgroup
$H$ of $G$, let $C(H)$ be the complex obtained by identifying each
chain with all its translates by $H$. Thus $C(G)$ is the singular
chain complex of $X$.

By the structure theorem $G$ is the product of a finite group $B$
and a free abelian group of rank $r$. Start with $H=B$ and adjoin
the elements of a basis of the free factor one at a time. We show
that each step replaces the number $s_n$ of independent classes in
degree $n>0$ by $s_n+s_{n-1}$ and squares the common multiplier.

*Initial classes.* In degree zero, for every $H$ use a single marked
vertex. Its class generates freely, since the coefficient sum descends
to $C(H)$ and every chain of sum zero bounds even before passing to
the quotient.

Start with no classes in positive degrees and multiplier $|B|$. If a
chain represents a cycle of $C(B)$, the sum of its translates by $B$
is a cycle before quotienting, since summing over $B$ kills translation
differences by elements of $B$. In positive degree this sum bounds,
and it represents $|B|$ times the original class.

*Adjoining one generator.* Let $g$ be the next generator. Work in
$C(H)$ and write $Dz=gz-z$. As in the
[argument for torsion-free homology](abelian-acyclic-chains-torsion-free-homology.md),
$D$ is injective on chains and there are homomorphisms $F$ raising
degree by one with $\partial Fz=Dz$ for every cycle $z$. These facts
use only the independence of $g$ over $H$, the free action and
commutativity. The next complex is the quotient by the image of $D$.

Fix $n>0$. Write $L(a)$ and $P(b)$ for the integer linear combinations
of the chosen cycles in degrees $n$ and $n-1$, respectively, with
coefficient vectors $a$ and $b$. Take the new cycles in the quotient
to be given by the columns of the map
$$
 T(a,b)=L(a)+F(P(b)).
$$
Indeed the boundary of $T(a,b)$ is $DP(b)$. If
$T(a,b)-\partial u=Dw$, then $D(P(b)-\partial w)=0$. Thus
$P(b)=\partial w$, so $b=0$. Now $w$ is a cycle and
$L(a)=\partial(u+Fw)$, so $a=0$. This proves independence.

*The new multiplier.* Suppose the old multiplier is $m$. Lift
a cycle of the quotient to a chain $z$ of $C(H)$ and write
$\partial z=Dy$. Injectivity of $D$ makes $y$ a cycle. Write
$my=P(b)+\partial c$. Then
$$
 z'=mz-F(P(b))-Dc
$$
is a cycle of $C(H)$, so $mz'=L(a)+\partial u$ for some $a,u$.
After passing to the quotient this gives
$m^2z=T(a,mb)+\partial u$.

Pascal's identity now gives $\binom rn$ classes after $r$ steps.
If $G$ is infinite then the finite factor cannot exhaust $G$,
so $r>0$. If $G$ is torsion-free the initial multiplier is one
and remains one throughout. $\blacksquare$
