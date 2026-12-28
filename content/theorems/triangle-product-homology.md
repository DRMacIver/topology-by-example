---
name: Integral homology from a perfect group acting on a product of triangle tilings
kind: general
concerns:
  properties: [path-connected, aspherical, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.TriangleGroups.Dual.homology
---
## Statement

Let $W,W'$ be two infinite [triangle groups](triangle-group-chamber-potentials.md).
Use indices modulo three and primes for the second group.
In $W$ the generators are $s_0,s_1,s_2$, with $s_i^2=1$ and
$r_i=s_{i+1}s_{i+2}$ satisfying $r_i^{n_i}=1$. The parameters
$n_i\ge 2$ are pairwise coprime, with $n_1,n_2\ge 7$, and likewise
for $W'$. Assume each $r_i$ has order exactly $n_i$, and likewise
for $r'_i$.

Let $X$ be a path connected [aspherical](../properties/aspherical.md)
space with perfect fundamental group $G$. Suppose there are
homomorphisms $G\to W$ and $G\to W'$ with the following properties.

* Both images consist of even words.
* If an element maps in each factor to a conjugate of a power of
  some $r_i$ or $r'_j$ respectively, it is the identity.
* The action of $G$ by left multiplication on $W\times W'$ has
  finitely many orbits.

Then the integral homology of $X$ is torsion-free and
$$
H_1(X;\mathbb Z)=H_3(X;\mathbb Z)=0,\qquad
H_4(X;\mathbb Z)\cong\mathbb Z,\qquad
H_k(X;\mathbb Z)=0\quad(k>4).
$$

## Proof

**Chains on one tiling.** In the first group take one triangle per
$w\in W$. Identify its edge $e_i(w)$ with $e_i(ws_i)$, with equal
labels at the endpoints. If $D$ is the subgroup of even words,
each edge has a unique even incident chamber. The vertices of type
$i$ correspond to cosets $d\langle r_i\rangle$ in $D$. In fact
the chambers at that vertex are reached by successive steps
$s_{i+1},s_{i+2}$, starting at $d$ and alternating. Write $v_i(w)$
for this vertex of chamber $w$. The boundaries are
$$
\partial w=e_0(w)+e_1(w)+e_2(w),\qquad
\partial e_i(w)=v_{i+2}(w)-v_{i+1}(w).
$$
Left multiplication by $D$ preserves these formulas.

The integral complex, augmented by summing vertex coefficients, is
exact. All vertices agree modulo edge boundaries by following a
word from one chamber to another. A two-cycle must have opposite
coefficients on adjacent chambers. As $W$ is infinite and chains
have finite support, every coefficient is zero.

For exactness at edges give each edge its own class $L_i(w)$ in
$C_1/\partial C_2$. In each triangle choose values $p_i(w)$ at
its vertices so that
$$
p_{i+2}(w)-p_{i+1}(w)=L_i(w).
$$
This is possible since the three classes sum to zero.
Across wall $i$ set $U_i(w)=p_j(ws_i)-p_j(w)$ for either $j\ne i$.
The two choices agree since the edge values on the two triangles
agree. Around a vertex the sum of the $U_i$ telescopes by using
that vertex at each step. Hence
[chamber integration](triangle-group-chamber-potentials.md) gives
$P(w)-P(ws_i)=U_i(w)$. Now $p_j(w)+P(w)$ depends only on $v_j(w)$.
Linearly extending these values on the vertices gives a map whose
composite with the edge boundary is the projection onto
$C_1/\partial C_2$. Every one-cycle therefore bounds.

**The product.** Choose a contraction $H$ to a base vertex, first
lifting the difference between each vertex and the base vertex
to edges, then filling the resulting circuits. With $P$ the projection
onto that vertex in degree zero and zero in higher degrees, this
gives $\partial H+H\partial=1-P$. The top-degree identity follows
from injectivity of the triangle boundary. Do the same for $W'$.
On the tensor product use
$$
\partial(a\times b)=\partial a\times b+(-1)^{\deg a}a\times\partial b.
$$
A contraction is $H\otimes 1+P\otimes H'$. Thus the augmented
product complex is exact. Stabilizers of vertices in $D$ are
conjugates of rotation subgroups and edge and chamber stabilizers
are trivial. Consequently $G$ acts freely on each product basis.
The [orbit complex](aspherical-orbit-complex.md) computes
the integral homology of $X$.

In degree four a cycle has coefficients alternating in both factors,
so its value at $(1,1)$ determines it. Every integer occurs since
parity is preserved by $G$ and there are only finitely many orbits
of chamber pairs. This gives $H_4\cong\mathbb Z$, and there are no
chains in higher degrees. The first group vanishes by perfectness and
[the degree-one Hurewicz theorem](degree-one-hurewicz.md).

**Filling three-cycles.** Work over $A=\mathbb Z/m$ with $m\ge 0$,
taking $A=\mathbb Z$ when $m=0$. Read the coefficients of an orbit
three-cycle upstairs, writing $u_i(x,y)$ for the coefficient on
$e_i(x)\times y$ and $v_j(x,y)$ for that on $x\times e'_j(y)$.
Because all basis actions are free, boundary coefficients downstairs
are the sums of the corresponding coefficients over translates,
counting all incidences. Thus the square at $(e_i(x),e'_j(y))$ gives
$$
v_j(x,y)+v_j(xs_i,y)=u_i(x,y)+u_i(x,ys'_j).
$$
The vertex-times-triangle equations, for even $x$, are
$$
\sum_{k=0}^{n_i-1}
\bigl(u_{i+1}(xr_i^k,y)-u_{i+2}(xr_i^k,y)\bigr)=0,
$$
and there are corresponding equations for $v$. The order condition
ensures that these sums list the incident even chambers once each.

Let $\epsilon(x,y)$ be the product of the parity signs of $x,y$
and put $U_i=\epsilon u_i$, $V_j=\epsilon v_j$. Each weight changes
sign when its step is reversed. The vertex equations say precisely
that the sums on the dihedral cycles vanish. Indeed in the second
step after $xr_i^k$ the edge of type $i+2$ is also incident with
$xr_i^{k+1}$, giving a cyclic shift of the second sum.
The square equation becomes
$$
U_i(x,y)+V_j(xs_i,y)=V_j(x,y)+U_i(x,ys'_j).
$$
Integrate $U$ on $W\times\{1\}$ and then $V$ along each
$\{x\}\times W'$. The square equation propagates the first
differences to every $y$, so the resulting function satisfies
$$
P(x,y)-P(xs_i,y)=U_i(x,y),\qquad
P(x,y)-P(x,ys'_j)=V_j(x,y).
$$
For $g\in G$ the difference $P(gz)-P(z)$ is constant in $z$
since the weights are invariant. The constant defines a homomorphism
$G\to A$, hence is zero. Therefore $\epsilon P$ descends to coefficients
on the finite set of chamber-pair orbits. They give a four-chain with
the required boundary since the two incident coefficients add.

With $m=0$ this gives $H_3=0$. If $m>0$ and $mz=\partial w$ for an
integral two-cycle $z$, then $w$ is a three-cycle modulo $m$. Lift a
filling to an integral four-chain $t$. Write
$w=\partial t+mw'$ and cancel $m$ in the free two-chain group to
obtain $z=\partial w'$. This excludes all remaining torsion.
$\blacksquare$
