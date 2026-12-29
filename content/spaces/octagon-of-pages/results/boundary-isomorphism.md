---
name: Complementary boundary maps in first homology
order: 2
status: lean
lean: TopologyByExample.CWOctagon.joint_bijective
---
## Statement

For integral [singular homology](../../../glossary/singular-homology.md)
the map
$$
((a_0)_*,(a_1)_*)\colon H_1(F)\longrightarrow
H_1(K_0)\oplus H_1(K_1)
$$
is an isomorphism.

## Proof

Use the Mayer–Vietoris sequence for the two open sets of a double
mapping cylinder obtained by deleting one end and then the other.
They retract onto the respective ends and the overlap retracts
onto the attaching space. Thus the map from the homology of the
overlap is the pair of attaching maps, with the second negated.

*The surface.* The graph has first homology the zero-sum triples
of integral edge coefficients. Its three circuit classes $\alpha_i$
are the differences of edges $i+1$ and $i+2$. They generate with
sole relation $\sum_i\alpha_i=0$. Use the same symbols for their
classes on the first graph of $F$. In $F$ the annuli identify the
corresponding classes on the two graphs. The remaining generators
in the Mayer–Vietoris sequence come from the kernel on degree zero
of the three circles. This kernel has basis the differences of
components $0,2$ and $1,2$. Lift these differences by the loops
$\beta_i$ that cross annulus $i$ at angle zero and return along
annulus $2$ at angle zero, for $i=0,1$. Thus
$\alpha_0,\alpha_1,\beta_0,\beta_1$ form a basis of $H_1(F)$.

*The spines.* Fix $b$ and abbreviate $p_i^b$ to $p_i$.
Each attaching circle goes to its own core, so the map on
degree zero is injective. The relations in degree one identify
$\alpha_i$ with $p_i e_i$, where $e_i$ travels once around core
$i$. Thus
$$
H_1(K_b)=\mathbb Z^3/\langle(p_0,p_1,p_2)\rangle.
$$
A basis is $e_0+e_1,e_2$, since $p_1-p_0=1$. Explicitly,
$a e_0+b' e_1+c e_2$ has coordinates
$(a+(a-b')p_0,c+(a-b')p_2)$.

*The boundary matrix.* The two collars of a crossing cancel in
homology, leaving the winding in the middle third. Consequently
$$
(a_b)_*\alpha_i=p_i e_i,\qquad
(a_b)_*\beta_i=q_i e_i-q_2 e_2.
$$
In the indicated bases the combined map has matrix
$$
\begin{pmatrix}
12&-12&-4&-3\\
9&-12&-2&-2\\
20&-20&-5&-4\\
20&-25&-4&-4
\end{pmatrix}.
$$
Its determinant is $1$. $\blacksquare$
