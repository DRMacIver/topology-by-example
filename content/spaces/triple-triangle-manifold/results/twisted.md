---
name: Integral cancellation with surface coefficients
order: 12
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.surface_saturated
---
## Statement

Let $C$ be the [product complex](../../../theorems/triangle-product-homology.md)
of the first two planes, with the action of the
[base group $\Pi$](covering.md). Use coefficients in the
[module $V$](lattice.md), with $(a,b)$ acting by $b$.

In degree $j$ take generators $[s,v]$ for cells $s$ of $C_j$
and $v\in V$, linear in $v$, with $[gs,gv]=[s,v]$ for $g\in\Pi$.
The boundary is $d[s,v]=[\partial s,v]$, extending the bracket
linearly in chains. Every image of $d$ is saturated. Thus if a
nonzero integer multiple of a chain bounds, the chain itself bounds.

## Proof

Write $C_j(V)$ for these groups. Since each basis action is free
and has finitely many orbits, choosing representatives identifies
$C_j(V)$ with a finite direct sum of copies of $V$. Equivalently
one can read the coefficients upstairs as equivariant functions
on cells. Then $[s,v]$ has value $gv$ on $gs$, zero off that
orbit. The same descriptions work with any coefficient module.

**Translation defects.** We will integrate cochains upstairs.
When the differences of a potential $p$ are equivariant, the
quantity $p(gu)-gp(u)=c(g)$ is independent of the vertex $u$
in a connected graph. It satisfies
$$
c(gh)=c(g)+gc(h).
$$
We need the two coefficient modules $V/mV$ with $m\ne0$,
and $\operatorname{Hom}(V,D_0)$ for an abelian group $D_0$,
with $(gf)(v)=f(g^{-1}v)$. Both have zero fixed group by
the [coefficient calculation](lattice.md), using the vanishing
of coinvariants for the second module.

Every such crossed homomorphism factors through $\Pi\to D'$.
Indeed, an element $k$ of the kernel acts trivially and commutes
with all $(1,b)$ with $\sigma(b)=1$. Their action on coefficients
is the whole $D'$-action, by [independence](labels.md) and
the fact that $K=\ker\mu$ acts trivially. Comparing $c(kg)$ and
$c(gk)$ for these $g$ gives $c(k)=0$. This proves the factorisation.

On $D'$ the values $a,b,c$ at $x,y,z=(xy)^{-1}$ determine a
crossed homomorphism exactly when
$$
N_x a=N_y b=N_z c=0,\qquad a+xb+xyc=0.
$$
Indeed the affine maps $v\mapsto a+xv$ and its two analogues
must satisfy the three power relations and the product relation
of the triangle presentation. These relations suffice as well.

**Degree zero.** Modulo boundaries all vertices give the same
class for each coefficient, by paths. Only the coinvariants
remain, and they are zero.

**Degree one.** Put $D_0=C_1(V)/dC_2(V)$. On edges upstairs
evaluate $s$ by the homomorphism $v\mapsto[s,v]\bmod dC_2(V)$.
This equivariant cochain is closed. Integrate from a fixed vertex
using exactness of $C$ to obtain a potential on vertices.
Its defect factors through $D'$ as above.

Lift the defect to $\operatorname{Hom}(V,D_1)$ for a torsion-free
group $D_1$ mapping onto $D_0$. To construct it, let
$$
M=V/V^x\oplus V/V^y\oplus V/V^z,\qquad
\delta(v)=([v],[x^{-1}v],[(xy)^{-1}v]),\qquad Q=M/\delta(V).
$$
Each summand of $M$ is torsion-free since $V^r=\ker(r-1)$.
If $\delta(v)$ is divisible by $m\ne0$ in $M$, then $v$ and
$x^{-1}v$ are fixed modulo $mV$ by $x$ and $y$ respectively.
Thus $v$ is fixed by both, so $v\in mV$ by the
[fixed group calculation](lattice.md). Cancelling $m$ in $M$
proves that $Q$ is torsion-free.

The three original values annihilate $V^x,V^y,V^z$ respectively
since the fixed subgroups are the norm images. The product
equation means the resulting map $M\to D_0$ kills $\delta(V)$.
Thus it descends to $Q$. Conversely the three coordinate maps
$V\to Q$ satisfy the norm and product equations by construction,
so give the desired lift of the defect. Take $D_1$ to be $Q$
plus a free summand mapping onto $D_0$.

Since $V$ is free we can lift the potential at one vertex per
orbit. Extend by the lifted affine action, using freeness of the
vertex action. Taking differences gives an equivariant closed
cochain lifting the original one. It induces a map $D_0\to D_1$
whose composite to $D_0$ is the identity. Thus $D_0$ is
torsion-free.

**Degree two.** Suppose $d w=m v$ for $w\in C_3(V)$ and
$m\ne0$. Modulo $m$ this gives a three-cycle. Read its
coefficients upstairs on the prisms, the products of an edge
and a chamber in either order. Each prism lies between two
chamber pairs. Multiply the coefficient by the product of the
parity signs of the starting chambers to obtain a directed
weight across the intervening wall.

The [prism incidence equations](../../../theorems/triangle-product-homology.md)
apply with coefficients in $V/mV$. Indeed each boundary value
is the sum of the incident values read at the corresponding
lifts. At a vertex times a chamber they give zero sum around a
dihedral cycle. At a pair of edges they give zero sum around
the square formed by the two wall steps. Thus the weights
integrate to a potential on chamber pairs by
[chamber integration](../../../theorems/triangle-group-chamber-potentials.md)
in one factor and then the other. The square equations ensure
both sets of differences hold everywhere.

The resulting defect on $D'$ lifts to one with values in $V$.
First lift $a,b,c$ arbitrarily. Each norm error is $m$ times a
fixed vector, since the norm is fixed and $V$ is torsion-free.
By the norm image calculation, subtract $m$ times a suitable
vector from each lift to make its norm zero. The product error
is now $m u$. Vanishing of the coinvariants gives
$$
V=(x-1)V+(y-1)V=(x-1)V+x(y-1)V.
$$
The first equality uses generation by $x,y$, and the second
holds because $x$ acts as the identity modulo $(x-1)V$.
Write $u=(x-1)u_1+x(y-1)u_2$. Subtract $m(x-1)u_1$ and
$m(y-1)u_2$ from the first two lifts. This kills the product
error while retaining zero norms.

Lift the potential on chamber representatives and extend by
the lifted affine action. The signed differences give an
integral three-cycle $w'$ since the dihedral sums telescope
and the square sums cancel. It reduces to $w$ modulo $m$.
Then $(w-w')/m$ has boundary $v$ by torsion-freeness.

**Degree three and beyond.** A four-cycle modulo $m$ has
opposite values on adjacent pairs of chambers, so after
multiplying by parity it is constant. Equivariance makes that
constant fixed by $D'$, hence zero. Any four-chain whose
boundary is divisible by $m$ is itself divisible by $m$,
which proves saturation. There are no higher chains. $\blacksquare$
