---
name: Higher homology of aspherical spaces with partial lifts of fundamental groups
kind: general
concerns:
  properties: [aspherical, path-connected, torsion-free-homology]
status: lean
lean: TopologyByExample.LiftedGroups.higher
---
## Statement

Let $X$ be [path connected](../properties/path-connected.md) and
[aspherical](../properties/aspherical.md). If the fundamental group at
every basepoint admits [partial lifts through a free group](order-two-partial-lifts.md),
then $H_n(X;\mathbb Z)=0$ for every $n\ge 2$.

## Proof

The assertion is immediate for the empty space. Otherwise fix $x\in X$
and put $G=\pi_1(X,x)$. Use the [marked singular chains](aspherical-torsion-free-abelian-homology.md)
$A_n$ with integral coefficients. The construction of these chains
uses only path connectedness and asphericity. They form an augmented
acyclic complex with $G$ acting freely on the basis of each $A_n$.
The boundary commutes with the action. Identifying translates of each
basis element gives the ordinary singular chains, with the projection
$\pi$ forgetting the marks.

Choose a marked vertex $e$. For each $g\in G$ choose a chain $v_g$
with $\partial v_g=ge-e$, possible by exactness in degree zero.
Let the free group $F(G)$ act on $A_1$ by sending the generator
$[g]$ to the affine bijection $z\mapsto gz+v_g$. Write $b(w)$ for
the image of zero under $w$ and $q:F(G)\to G$ for the projection.
Composition and inversion give
$$
b(uv)=b(u)+q(u)b(v),\qquad \partial b(w)=q(w)e-e.
$$

For a finite $S\subseteq G$ let $\ell_S$ be a partial lift and put
$B_S(g)=b(\ell_S(g))$. Say that a formula holds eventually if it
holds for every $S$ containing some fixed finite set. For fixed
$g,h\in G$ we have eventually
$$
\partial B_S(g)=ge-e,\qquad B_S(gh)=B_S(g)+gB_S(h).
$$

For each orbit of marked vertices choose a representative $a$ and a
chain $t_a$ with $\partial t_a=a-e$. Define $P_{0,S}:A_0\to A_1$
by linear extension of
$$
P_{0,S}(ga)=B_S(g)+gt_a.
$$
The basis action is free, so the formula is unambiguous. Writing
$\epsilon$ for the augmentation, for each $z\in A_0$ and $g\in G$
we have eventually
$$
\partial P_{0,S}z=z-\epsilon(z)e,\qquad
P_{0,S}(gz)=\epsilon(z)B_S(g)+gP_{0,S}z.
$$
Indeed the identities on basis elements follow from those for $B_S$,
and each chain uses only finitely many basis elements.

For $j\ge 1$ construct equivariant linear maps
$P_{j,S}:A_j\to A_{j+1}$ such that for each cycle $z\in A_j$
we have $\partial P_{j,S}z=z$ eventually. Given the preceding
operator, put $f_S(z)=z-P_{j-1,S}\partial z$. For every fixed $z$
this is eventually a cycle, and for each $g$ we have
$f_S(gz)=gf_S(z)$ eventually. For $j=1$ this uses
$\epsilon\partial z=0$. For larger $j$ it follows by induction since
$\partial z$ is a cycle.

Choose one representative $a$ of each basis orbit of $A_j$. For
each $S$ take $P_{j,S}a$ to be a filling of $f_S(a)$ if possible
and zero otherwise. Extend equivariantly and linearly. Exactness gives
$\partial P_{j,S}a=f_S(a)$ eventually for each $a$. Eventual
equivariance of $f_S$ gives the identity for each translate and finite
support gives it for each fixed chain. On a cycle $z$ this gives the
required formula.

Finally lift an ordinary $n$-cycle to a chain $z\in A_n$. Then
$\pi\partial z=0$. Since $n-1\ge 1$, choose $S$ with
$\partial P_{n-1,S}\partial z=\partial z$. The correction
$P_{n-1,S}\partial z$ has zero projection because $P_{n-1,S}$ is
equivariant and therefore induces a map on orbit chains. Thus
$z-P_{n-1,S}\partial z$ is a cycle projecting to the given one.
It bounds by exactness, and projecting its filling proves the result.
$\blacksquare$
