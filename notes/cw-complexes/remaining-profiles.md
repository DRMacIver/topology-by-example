# What remains in the compact connected CW study

The monograph's index is the exact set difference between the candidate
cover and the distinct witnessed assignments. Its first twelve coordinates
are homotopy invariants. The other seven start with the fixed-point
property. The arguments below are research notes. They supply no extra
witnesses or exclusions to that count.

## The remaining classification problem

Which assignments in the monograph's index of unresolved profiles occur
on compact connected CW-complexes? The index specifies the problem for
each assignment, including the negatives. In version 0.8.0 the bounds
are 243 and 443. All eight candidates of dimension at most one and all
twelve acyclic candidates occur. The following disjoint parts of the
remaining problem are counted at the first applicable line.

| Condition | Count |
| --- | ---: |
| Homogeneous, Euler characteristic zero, every homeomorphism has a fixed point | 46 |
| Other homogeneous complexes | 80 |
| Aspherical | 32 |
| Fixed-point property and Euler characteristic zero | 30 |
| Other complexes with the fixed-point property | 4 |
| Remaining complexes | 8 |

The last eight are H-spaces with torsion in integral homology. Their
fundamental groups are either trivial or infinite torsion-free abelian.
In each case there are four choices for finiteness of the orbit set
and the homeomorphism fixed-point property. These counts measure what
is missing from this study. They make no assertion about which cases
are open in the literature.

### A construction to investigate

The finite-space work on attaching a Klein bottle suggests a route to
the four cases in the penultimate line. Glue the boundary of a Möbius
band to the [generator circle](../../content/spaces/higman-four-block-complex/abelian-fundamental-group.md)
$S_0$ in the four-block complex.
The two maps on fundamental groups are injective, one by the Higman
presentation and one by multiplication by two. Thus the union is
aspherical with torsion-free fundamental group. Mayer–Vietoris gives
first homology cyclic of order two and zero higher homology.

Taking the product with the suspension of the real projective plane
preserves rational acyclicity and introduces higher homotopy. Taking
the product instead with the complex projective plane gives rational
cohomology ring $\mathbb Q[x]/(x^3)$ with $|x|=2$. Every self-map has
Lefschetz number $1+d+d^2>0$ where $d$ is its multiplier in degree two.
Both products are nonhomogeneous, as one sees from the different local
dimensions in the interiors of the band and of a top simplex in the
four-block complex. Triangulation gives finitely many homeomorphism
orbits. Attaching an oscillating cylinder to a prism gives the other
orbit choice, preserving the Lefschetz calculation. These constructions
still require checked realisations and proofs of their full profiles.

## A single manifold question

[Can a nontrivial compact connected homogeneous aspherical CW-complex be
rationally acyclic?](../../content/problems/aspherical-rationally-acyclic-manifold.md)
Among the 443 candidates this selects just `0000110010001001011`.
Read the candidate strings in the order of the property table and require
positions 6, 9 and 16 to be one and position 14 to be zero, numbering from one.

The top-dimensional cells and homogeneity give a closed connected manifold
of positive dimension. Conversely, a connected manifold is homogeneous
by moving a point in successive balls, with homeomorphisms supported
in those balls. A prospective example must carry an actual finite CW
structure. Poincaré duality rules out orientability. The Euler number is
one, so the dimension is even. The orientation double cover would be a
rational homology sphere. Indeed its invariant rational cohomology is
that of the quotient. Since the involution reverses orientation, Poincaré
duality pairs the invariant subspace in each degree with the anti-invariant
subspace in complementary degree. Asphericity passes to the cover.

The fundamental group must be infinite, torsion-free and nonabelian.
The first two assertions follow from asphericity, finite dimension and the
nonzero first integral homology, which itself is finite by rational
acyclicity and finite generation. An abelian group with this abelianisation
could not be infinite. A search of the local problem catalogue, examples
and monograph did not settle the question. No general literature search
for rational homology spheres with free involutions was made.

### An unsuccessful construction

Try a small cover of a product of two pentagons. There are sixteen chambers,
and the weighted face count is $16(1-5/2+5/4)^2=1$. Right-angled hyperbolic
pentagons give a product geometry. Label the facets by nonzero vectors in
$\mathbb F_2^4$. Glue across each facet by adding its label to the chamber
coordinate. At every vertex the four incident labels must be a basis, so
the gluing has manifold charts. One can unfold these charts in the product
of the two pentagon tilings.

For a character $u$ of the chamber group, take the union of facets on
which $u$ pairs oddly with the label. The character part of the rational
cellular cochain complex is the relative cochain complex of the chamber
modulo that union. Indeed, a face stabiliser is generated by the labels
of its incident facets. A cochain transforming by the character vanishes
on every face with nontrivial character on its stabiliser. Elsewhere its
value on one chamber determines all the others, with coboundary inherited
from that chamber.

The relative pair is a product of two disk pairs, with the selected edges
of each pentagon as the relative subspace. By Künneth at least one factor
must have zero relative cohomology for every nonzero $u$. This happens
exactly when its selected edges form a nonempty proper interval in cyclic
order. Equivalently the five signs have two changes.

Here is reproducible Python for the exhaustive check. Integers encode
four-bit vectors. A change of basis puts the first adjacent pair of each
pentagon in the displayed positions. For each labelling the set of
nonzero vectors in all its adjacent spans consists of its labels and
successive sums. Thus the two sets must be disjoint.

```python
from collections import Counter
from itertools import product

def options(a, b):
    allowed = [x for x in range(1, 16) if x & (a | b)]
    for rest in product(allowed, repeat=3):
        seq = (a, b, *rest)
        sums = [x ^ y for x, y in zip(seq, seq[1:] + seq[:1])]
        if all(x & (a | b) for x in sums):
            bad = {u for u in range(1, 16)
                   if sum((u & x).bit_count() % 2 for x in sums) != 2}
            yield set(seq) | set(sums), bad

pairs = product(options(1, 2), options(4, 8))
print(Counter(len(u & v) for (a, u), (b, v) in pairs if a.isdisjoint(b)))
```

There are 6,375 admissible ordered pairs in this normalisation.
The numbers with two, four, six and eight surviving nontrivial characters
are 1,600, 3,200, 1,400 and 175 respectively. None give rational acyclicity.
This search concerns only one chamber and one gluing scheme.

## Two wider obstructions

The simultaneous conditions of homogeneity, vanishing Euler characteristic
and the homeomorphism fixed-point property select 46 candidates and no
verified examples. In the smooth closed case a nowhere-zero vector field
gives a fixed-point-free time map for all sufficiently small positive times.
Compactness and finitely many flow boxes give a common time bound. A proof
for arbitrary topological manifolds with a CW structure would need to
justify the replacement for this smooth argument. Showing that a continuous
map moves every point would not suffice.

The catalogue question TBE-OP-4975 asks for a homogeneous H-space without
a compatible group structure. The octonionic seven-sphere suggests the
multiplication. Nonassociativity of this multiplication alone says nothing
about other multiplications on the sphere.

## A proposed route for TBE-OP-4980

This question asks for the fixed-point property together with Euler
characteristic zero. Here is an informal argument to formalise.

Put $Y=\Sigma\mathbb{HP}^3$. Its reduced integral cohomology has a copy of
$\mathbb Z$ in each of degrees 5, 9 and 13 and vanishes otherwise. Over
$\mathbb F_3$ the cohomology of $\mathbb{HP}^3$ is generated by a class
$x$ of degree four with $x^4=0$. The first Steenrod reduced power carries
$x$ to a nonzero multiple of $x^2$ and $x^2$ to a nonzero multiple of $x^3$.
To see this, first work on $\mathbb{HP}^\infty$ and pull back along
$\mathbb{CP}^\infty\to\mathbb{HP}^\infty$ induced by the circle in the unit
quaternions. The underlying complex bundle splits as a line and its dual,
so $x$ pulls back to $-t^2$ for a suitable generator and the pullback is
injective. Apply $P^1t=t^3$ and the Cartan formula. The coefficients 2 and
4 are units modulo three. Restrict to quaternionic projective three-space.

Reduced powers commute with suspension. Naturality now forces any self-map
of $Y$ to have the same scalar $a$ on all three reduced groups modulo
three. Its Lefschetz number is $1-3a=1$ modulo three. This would prove the
fixed-point property for $Y$, whose Euler characteristic is $-2$.

The complex projective plane has the fixed-point property by the
calculation $1+d+d^2>0$. Wedge it with $Y$. For a self-map of the wedge
that moves the gluing point, project to the summand containing its image
and restrict to that summand. A fixed point of this map is away from the
gluing point and is consequently a fixed point of the original map.
The wedge has Euler characteristic $-2+3-1=0$. The missing formal inputs
include the quaternionic calculation and natural, stable reduced powers.
No award or witness rests on this argument.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
