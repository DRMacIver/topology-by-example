---
name: A Künneth basis for spaces with free integral homology
kind: general
concerns: {properties: [torsion-free-homology, finitely-generated-homology, trivial-first-homology]}
status: lean
lean: TopologyByExample.Kunneth.basis_apply
---
## Statement

Let $X,Y$ have free [integral singular homology](../glossary/singular-homology.md)
in every degree. For each $i,j$ choose bases $B_i$ of $H_i(X)$
and $D_j$ of $H_j(Y)$. Then a basis of $H_n(X\times Y)$ consists of
the [cross products](integral-cross-product.md)
$$
b\times d,\qquad b\in B_i,\quad d\in D_j,\quad i+j=n.
$$

## Proof

*Splitting chains.* For either space write $C_n,Z_n,A_n$ for its
chains, cycles and boundaries, respectively. Choose lifts of the
homology basis into $Z_n$, yielding $Z_n=A_n\oplus H_n$ after
identifying homology with the span of these lifts. Also choose a
section of $\partial\colon C_{n+1}\to A_n$. Such a section exists
inductively. Indeed, $Z_0=C_0$ is free. Once $Z_n$ is a direct
summand of $C_n$, so is $A_n$, which makes it projective and
gives a section. The section makes $Z_{n+1}$ a direct summand of
$C_{n+1}$.

This gives a projection $P$ onto the chosen representatives.
On each boundary take the chosen lift to the next chain group,
and put $h=0$ on the other two summands, the representatives and
the lifts of lower boundaries. Then $\partial h+h\partial=1-P$.
For the two spaces denote the projections by $P,Q$ and the
homotopies by $h,k$. On the tensor complex
$T=C_*(X)\otimes C_*(Y)$ the formula
$$
a\otimes b\longmapsto h(a)\otimes b+(-1)^iP(a)\otimes k(b)
\qquad(a\in C_i(X))
$$
gives a homotopy from the identity to $P\otimes Q$, by the tensor
boundary formula. Thus the tensors of the chosen representatives
give a basis in homology. Every cycle differs from its projection
by a boundary, and the projection kills boundaries.

*Comparison with the product.* Write $F\colon T\to C_*(X\times Y)$
for the [chain cross product](integral-cross-product.md). To
construct a natural chain map in the other direction use the same
induction on generators. A singular $n$-simplex in the product is
a pair of singular $n$-simplices, so use the diagonal simplex in
$\Delta^n\times\Delta^n$ as generator. In degree zero send a vertex
to the tensor of its two vertices. At each step the required
filling exists in the tensor complex of the two simplices. Indeed,
their homology is free on a single generator in degree zero, so
the splitting just proved makes this tensor complex acyclic in
positive degrees and exact at the kernel of the augmentation.

Both composites are chain homotopic to the identity. For either
composite $D$, construct a natural homotopy $s$ by the same method.
The maps agree in degree zero. On a generator $u$ of positive
degree, the chain
$$
D(u)-u-s(\partial u)
$$
is a cycle by the homotopy equation in lower degrees. It bounds
on the model, so use a filling as $s(u)$ and transport it to all
generators of that degree. This proves
$\partial s+s\partial=D-1$. Consequently $F$ carries the tensor
basis in homology to a basis of the product, as claimed. $\blacksquare$
