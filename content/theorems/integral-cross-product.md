---
name: Naturality of the integral cross product
kind: general
concerns: {properties: [torsion-free-homology, trivial-first-homology, acyclic]}
status: lean
lean: TopologyByExample.Kunneth.cross_natural
---
## Statement

For spaces $X,Y$ the integral [singular homology](../glossary/singular-homology.md)
cross product is a bilinear map
$$
H_i(X)\times H_j(Y)\longrightarrow H_{i+j}(X\times Y),
\qquad (x,y)\longmapsto x\times y .
$$
For continuous maps $f\colon X\to X'$ and $g\colon Y\to Y'$ it satisfies
$$
(f\times g)_*(x\times y)=f_*x\times g_*y .
$$

## Proof

Give the tensor complex $T=C_*(X)\otimes C_*(Y)$ total degree and
boundary
$$
\partial(a\otimes b)=\partial a\otimes b+(-1)^i a\otimes\partial b
\qquad(a\in C_i(X)).
$$
A basis tensor $\sigma\otimes\tau$ of bidegree $(i,j)$ is the
image of the pair of identity simplices in the model
$(\Delta^i,\Delta^j)$ under a unique pair of maps, namely $\sigma,\tau$.

Construct a natural chain map $F\colon T\to C_*(X\times Y)$ by
induction on total degree. In degree zero take a pair of vertices
to the corresponding vertex of the product. Suppose the map is
defined in all lower degrees. For each model take the image of
the boundary of the generating tensor. It is a cycle since
$\partial^2=0$ and, in degree zero, has coefficient sum zero.
It therefore bounds in the contractible product of simplices.
Choose a filling as the image of the generator, then send it
forward by $\sigma\times\tau$ to define the image of any basis tensor.
This prescription commutes with all pairs of maps by construction.

A tensor of two cycles is a cycle. If either cycle is a boundary,
so is the tensor, by the displayed boundary formula. Thus
$[a]\times[b]=[F(a\otimes b)]$ is well defined and bilinear.
Naturality follows from that of $F$. $\blacksquare$
