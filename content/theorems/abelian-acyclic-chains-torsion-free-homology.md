---
name: Torsion-free homology from a free action on acyclic chains
kind: general
concerns:
  properties: [torsion-free-homology]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.chains_torsionFree
---
## Statement

Let $G$ be a torsion-free abelian group. For each $n\ge 0$ let $G$ act
freely on a set $A_n$, and let $C_n$ be the free abelian group on $A_n$.
Suppose the $C_n$ form a chain complex with $G$-equivariant boundary
$\partial$. Assume every cycle in positive degree bounds and the
boundaries in degree zero are exactly the chains with coefficient sum
zero.

Suppose there are surjections from $A_n$ to the singular $n$-simplices
of $X$ whose fibres are the $G$-orbits and whose linear extensions
commute with the boundary. Then $X$ has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

For $H\le G$ write $C(H)$ for the complex obtained by imposing
$hc=c$ for every $h\in H$ and every chain $c$. In each degree the
quotient is free abelian on the $H$-orbits of basis elements. Indeed,
choosing one representative of each orbit gives an inverse to the
map taking generators to their orbits. In particular $C(G)$ is the
integral singular chain complex of $X$.

*Translation acts trivially on homology.* Fix $g\in G$ and put
$D(c)=gc-c$. Construct $G$-equivariant homomorphisms
$F_n\colon C_n\to C_{n+1}$ satisfying
$$
  D = \partial F_n + F_{n-1}\partial
$$
with the last term omitted in degree zero. On one representative $s$
of each $G$-orbit choose $F_n(s)$ with boundary
$D(s)-F_{n-1}(\partial s)$. In degree zero $D(s)$ has coefficient
sum zero. In higher degrees the required boundary is a cycle by the
preceding identity in degree $n-1$ and $\partial^2=0$. Thus these
choices are possible. Extend by equivariance and linearity. Freeness
makes the extension well defined, and commutativity makes $D$
equivariant, so the identity holds on all chains. It descends to
$C(H)$ for every $H$. In particular $D$ sends cycles to boundaries
there.

*Adjoining an independent generator.* Suppose $C(H)$ has torsion-free
homology and no positive power of $g$ belongs to $H$. Work in $C(H)$.
The operator $D$ is injective in every degree. Indeed, the $g$-orbits
on $H$-orbits of basis elements are infinite by freeness and the
power condition. A $g$-invariant chain has constant coefficients on
each such orbit and finite support, so vanishes. Quotienting by the
image of $D$ gives $C(\langle H,g\rangle)$.

Let $z$ represent a cycle in this last quotient whose multiple by a
positive integer $k$ bounds. In $C(H)$ write
$$
  \partial z=Dy,\qquad kz-\partial a=Dp.
$$
Injectivity of $D$ gives $\partial y=0$ and $ky=\partial p$.
By torsion-freeness $y=\partial b$. Then $z-Db$ and $p-kb$ are
cycles. In degree zero omit $y$ and take $b=0$, so these are again
cycles. Since
$$
  k(z-Db)-\partial a=D(p-kb)
$$
is a boundary, torsion-freeness gives that $z-Db$ bounds. Hence $z$
bounds in the quotient.

*Passing to the full group.* For the trivial subgroup the homology
in positive degrees vanishes and degree-zero homology embeds in
$\mathbb Z$ by the coefficient sum. Every finitely generated subgroup
of $G$ is free abelian by the structure theorem, so adjoining the
elements of a basis one at a time proves torsion-freeness for all
such subgroups.

Finally, lift a cycle and a chain bounding a positive multiple of
it from $C(G)$ to $C$. The two relations saying that the first is
a cycle and the second has the prescribed boundary hold modulo
finite sums of differences $hc-c$. The finitely many elements $h$
in those sums generate a subgroup $H$ for which both relations
already hold in $C(H)$. The cycle bounds there and hence in $C(G)$.
$\blacksquare$
