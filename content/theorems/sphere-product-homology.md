---
name: Homology of a product with a sphere
kind: general
concerns: {properties: [trivial-first-homology, torsion-free-homology, finitely-generated-homology, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CWComplexes.SphereProd.splitting
---
## Statement

Let $B$ be nonempty and path connected and let $D$ be a commutative ring.
For $k,n\ge 0$ there is an isomorphism
$$
H_n(S^k\times B;D)\cong H_n(B;D)\oplus H_{n-k}(B;D)
$$
under which projection onto $B$ induces projection onto the first summand.
Groups in negative degrees are zero.

## Proof

Write $H_n$ for homology with coefficients in $D$.
For $k=0$ the product is a disjoint union of two copies of $B$.
The map to $H_n(B)$ adds their two coordinates, so taking their sum
and the second coordinate gives the required isomorphism.

Suppose the result holds for $k$. Cover $S^{k+1}$ by the complements
of two opposite poles and take products with $B$. Both pieces retract
by deformation onto copies of $B$, and the intersection retracts onto
$S^k\times B$. Under these identifications the map from the intersection
in the Mayer–Vietoris sequence is
$$
H_j(B)\oplus H_{j-k}(B)\longrightarrow H_j(B)\oplus H_j(B),
\qquad (a,b)\longmapsto(a,-a).
$$
Its cokernel is $H_j(B)$ by addition and its kernel is $H_{j-k}(B)$.
In degree $n>0$ exactness therefore gives a short exact sequence
$$
0\longrightarrow H_n(B)\longrightarrow H_n(S^{k+1}\times B)
\longrightarrow H_{n-1-k}(B)\longrightarrow 0.
$$
Projection to $B$ splits the injection, since it induces addition
on the two pieces. In degree zero the projection is an isomorphism
by path connectedness. $\blacksquare$
