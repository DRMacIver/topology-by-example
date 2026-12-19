---
value: true
status: lean
lean: TopologyByExample.CWFrame.positive_free
---
We compute the integral homology, writing $H_n(B)$ for $H_n(|B|;\mathbb Z)$
when $B$ is an order. For each double cylinder use the
[two subcomplexes and their retractions](simply-connected.md).
The Mayer–Vietoris sequence in reduced homology has the terms
$$
\widetilde H_n(C)\xrightarrow{(f_*,-g_*)}
\widetilde H_n(U)\oplus\widetilde H_n(V)
\longrightarrow\widetilde H_n(D(f,g))
\longrightarrow\widetilde H_{n-1}(C).
$$
In particular the two maps out of $C$ agree on homology after
inclusion in the double cylinder.

*The initial relation.* The complexes of $S,Y$ are double suspensions
of their bottom layers. The reduced homology of a suspension is that
of the original space shifted up one degree, naturally for suspended
maps, by Mayer–Vietoris on the cones. Thus the only positive homology
of these orders is in degree two. Choose the generator $z$ of $H_2(S)$
corresponding to $[1]-[0]$ in reduced degree zero. In $Y$ the classes
$e_i=(E_i)_*z$ correspond to $[i+1]-[i]$ with indices modulo $5$.
The first four differences form a basis of the group of integer
combinations of five points with coefficient sum zero. The fifth is
$e_4=-e_0-e_1-e_2-e_3$.

The source in the construction of $A$ is a point. Hence the two
inclusions give $H_2(A)=\mathbb Z^2$, and its other positive homology
groups vanish. In the construction of $Z$ the two generators map to
$$
(e_3,-z),\qquad (e_4,-z)
\quad\text{in }H_2(Y)\oplus H_2(S).
$$
These are independent, since the coefficient of $e_2$ detects the
second generator and that of $e_3$ then detects the first. Thus
$H_3(Z)=0$ and $H_2(Z)$ is their cokernel. Eliminating $z$ and $e_2$
gives a free basis $v_0,v_1,v_3$ from $e_0,e_1,e_3$. With $v_2$ the
image of $e_2$ we have
$$
v_0+v_1+v_2+2v_3=0.
$$
All other positive homology groups vanish.

*Adding a square.* The [homology of the product](../../theorems/sphere-product-homology.md)
$|S|\times|S|$ is $\mathbb Z^2$ in degree two and $\mathbb Z$ in degree
four, with no other positive groups. The two axes give a basis in
degree two, since the two projections recover their coordinates and
the group is free of rank two. Hence $[\alpha,\beta]$ induces an
isomorphism in degree two. In the sequence for the new double cylinder
the map from $H_2(A)$ is injective and its cokernel is identified with
$H_2(B)$ by the right inclusion. No third homology appears. In degree
four both neighbouring groups from $A$ vanish, so the two target
inclusions give a direct sum. All other positive groups remain zero.

It follows after four steps that
$$
H_2(X)\cong\mathbb Z^3,\qquad H_4(X)\cong\mathbb Z^4 .
$$
The same $v_i=(u_i)_*z$ still satisfy the displayed relation, and
both axes of $\mu_i$ send $z$ to $v_i$. The only remaining nonzero
group is $H_0(X)\cong\mathbb Z$ by [path connectedness](connected.md).
$\blacksquare$
