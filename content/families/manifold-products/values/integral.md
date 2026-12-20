---
property: torsion-free-homology
value: true
when: [integral]
status: lean
lean: TopologyByExample.ManifoldProducts.homology
lean_proof: "(TopologyByExample.ManifoldProducts.homology m odd).mpr h_integral"
---
We use integral coefficients. For the indicated orders, the
[initial complex](connected.md) $K$ has free homology. Indeed
$|I|$, $|W|$ and $|H|$ are acyclic. The reduced homology of $|C|$
is the direct sum of that of a circle and a two-sphere, and
$|C\times I|$ has the same homology as $|C|$ by Künneth. We show
how this gives torsion-free homology of $M(P)$.

*Duality.* Let $\Delta$ be the full simplex on $V$. For $j>0$,
complementation of faces gives
$$
\widetilde H_j(K^*)\cong H^{N-j-2}(\Delta,K)
\cong\widetilde H^{N-j-3}(K).
$$
For the first isomorphism, order $V$, numbering its elements from
zero. In the augmented simplicial chain complex send a face $B$ of
$K^*$ to the cochain dual to $V\setminus B$, multiplied by
$(-1)^{\sum_{i\in B}i}$ using the chosen numbering. The complements
are exactly the nonfaces of $K$, giving a basis of the relative
cochains. Deleting $i$ from $B$ corresponds to adjoining $i$ to
its complement. The numbers of earlier vertices in the two sets
add to $i$, so the sign makes the boundary correspond to the
coboundary. The second isomorphism follows from the exact sequence
of the pair since $\Delta$ is contractible. The universal coefficient
theorem gives free cohomology of $K$ since its homology is free of
finite rank. Thus $K^*$ has torsion-free homology too.

*The ambient sphere.* Take the order of all pairs $(A,B)$ of
disjoint nonempty subsets of $V$ with inclusion in both coordinates,
and write $S$ for its realisation. The [threshold coordinates](homogeneous.md)
without the face restrictions identify $S$ with
$$
\{x\in\mathbb R^V\mid \max_i x_i=1,\ \min_i x_i=-1\}.
$$
This is a sphere of dimension $N-2$. Subtract the mean coordinate
and normalise to unit length in the hyperplane of coordinate sum
zero. Conversely every unit vector there has distinct maximum and
minimum, so a unique positive rescaling and translation by a constant
puts these extrema at $1$ and $-1$. Both operations are continuous.

Let $U$ be the subcomplex defined by $A\in K$ and $W'$ the one
defined by $B\in K^*$. If $A\notin K$, then $V\setminus B$
contains $A$ and cannot be a face of $K$, so $B\in K^*$.
For any chain this dichotomy at the largest pair puts the entire
chain in one subcomplex. Hence
$$
S=U\cup W',\qquad M(P)=U\cap W'.
$$

*The two subcomplexes.* Projection onto $A$ gives a homotopy
equivalence from $U$ to the barycentric subdivision of $K$.
Indeed, for each nonempty face $F$ the subcomplex over $A\subseteq F$
contracts by the order maps
$$
(A,B)\le (A,B\cup F^c)\ge (A,F^c)\le (F,F^c),
$$
where $F^c=V\setminus F$ is nonempty. Two pointwise ordered maps
give homotopic realisations by triangulating the product with an
interval.

To see why the contractions suffice, construct an inverse up to
homotopy on each chain of faces with largest member $F$ by mapping
the simplex into the subcomplex over $A\subseteq F$. Proceed in
order of dimension. The boundary already maps into this subcomplex,
since these subcomplexes are nested under inclusion of $F$, and
contractibility gives the extension. The composite on $U$ and the
identity send each simplex with largest pair $(A,B)$ into the
contractible subcomplex over the subsets of $A$. Extend a homotopy
over successive simplex prisms in these same subcomplexes. The
composite on the subdivision of $K$ is homotopic to the identity
by the same extension over prisms, using the cone of nonempty
subfaces of $F$. Exchanging coordinates and applying this argument
to $K^*$ gives $W'\simeq |K^*|$.

*The intersection.* Both inclusions in $S$ induce zero on positive
homology. Indeed $U$ misses the pair $(\{g\},\{i\})$ for an unused
vertex $g$ and an original vertex $i$, while $W'$ misses
$(\{i\},V\setminus\{i\})$. Each inclusion therefore factors through
a punctured sphere, which is contractible. Mayer–Vietoris now gives
for $j>0$ the short exact sequence
$$
0\longrightarrow H_{j+1}(S)\longrightarrow H_j(M(P))
\longrightarrow H_j(U)\oplus H_j(W')\longrightarrow0.
$$
Both outer groups are torsion-free. A torsion element in the middle
would map to zero on the right and hence belong to the torsion-free
image of $H_{j+1}(S)$, forcing it to vanish. Degree zero is free
as well. Since the sphere
$S^d$ has free integral homology, the Künneth formula gives only
direct sums of copies of these groups for $S^d\times M(P)$.
$\blacksquare$
