# What remains in the compact connected CW study

**Update for 0.12.0.** The
[fixed-point-free homeomorphism theorem](../../content/theorems/cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md)
rules out the 21 assignments in version 0.11.0 requiring homogeneity,
Euler characteristic zero and fixed points for every homeomorphism.
There are 390 witnessed assignments and 391 candidates. The
[remaining profile](../../monographs/wip/compact-connected-cw-complexes/generated/frontier_triage.tex)
asks for a homogeneous aspherical H-space with infinite abelian
fundamental group and no compatible group structure. Such a space
would have the [homotopy type of a torus](../../content/theorems/cw-abelian-aspherical-torus.md).
It could not admit a [transitive compact group action](../../content/theorems/cw-compact-transitive-torus.md).
The earlier investigations below describe earlier versions.

**Update for 0.11.0.** At this stage there were 22 unresolved assignments out of 412 candidates. All required
homogeneity. For 21 of them the
[fixed-point question reduces to three-manifolds](../../content/theorems/cw-homogeneous-homeomorphisms-three.md).
The other asked for a homotopy torus without a compatible group structure.
The [examples guide](../algebraic-topology/examples.md) records the
16 additional witnesses since version 0.10.0.

**Update for 0.10.0.** The [classification](../algebraic-topology/examples.md)
then had 374 witnesses among 443 candidates. The [small cover](../../content/spaces/rationally-acyclic-small-cover/index.md)
answers the manifold question below. Subdividing a cross edge in the
join of the pentagons changes the character calculation. The counts
and unsuccessful construction below describe the earlier investigation.

The monograph's index is the exact set difference between the candidate
cover and the distinct witnessed assignments. Its first twelve coordinates
are homotopy invariants. The other seven start with the fixed-point
property. The arguments below are research notes. They supply no extra
witnesses or exclusions to that count.

## The remaining classification problem

Which assignments in the monograph's index of unresolved profiles occur
on compact connected CW-complexes? The index specifies the problem for
each assignment, including the negatives. In version 0.8.0 the bounds
are 315 and 443. All eight candidates of dimension at most one and all
twelve acyclic candidates occur. The following disjoint parts of the
remaining problem are counted at the first applicable line.

| Condition | Count |
| --- | ---: |
| Homogeneous, Euler characteristic zero, every homeomorphism has a fixed point | 46 |
| Other homogeneous complexes | 47 |
| Other aspherical complexes | 6 |
| Other complexes with the fixed-point property and Euler characteristic zero | 29 |

These counts measure what is missing from this study. They make no
assertion about which cases are open in the literature. The 47 in
the second line consist of seven H-space cases, twelve other
aspherical cases, eleven further fixed-point cases and seventeen
in which every homeomorphism has a fixed point but some continuous
map does not.

### What the attachments settle

The [torsion prisms](../../content/families/torsion-prisms/index.md)
use a section of a Klein bottle in place of the proposed boundary of
a Möbius band. Killing its class leaves torsion in first homology.
A degree-two torus map and a second attachment place the torsion in
degree two instead. The two bases and two products give eight examples
with the fixed-point property. The
[perfect prisms](../../content/families/perfect-prisms/index.md) give
sixteen more aspherical examples, all failing that property.
The [square prisms](../../content/families/square-prisms/index.md)
supply six aspherical examples with the fixed-point property and
Euler characteristic three. All six remaining nonhomogeneous
aspherical candidates require the fixed-point property at Euler
characteristic zero. None can have a
circle retract. In particular, positive first Betti number is impossible.

The [bundle over the real projective plane](../../content/spaces/dihedral-projective-bundle/index.md)
and three products account for four more homogeneous cases. The
[six-square surfaces](../../content/spaces/six-square-surface/index.md)
and their products, the [twisted sphere bundle](../../content/spaces/twisted-two-sphere-bundle/index.md)
and the [cyclic torus bundle](../../content/spaces/cyclic-three-torus-bundle/index.md)
with its sphere product account for eight others.

The [octonion automorphism group](../../content/spaces/octonion-automorphism-group/index.md),
two products and eight [modified prisms](../../content/families/octonion-prisms/index.md)
supply the missing compact group cases and all eight nonhomogeneous
H-space cases with torsion in homology. Another eighteen
[manifold products](../../content/families/manifold-products/index.md)
come from the order of disjoint face pairs. The construction preserves
the fundamental group and detects integral homology torsion, while
doubling the Euler characteristic.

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

## Fixed points at Euler characteristic zero

The [wedge of five summands](../../content/spaces/four-square-suspension-wedge/index.md)
answers TBE-OP-4980 affirmatively. The
[four-square complex](../../content/spaces/four-square-complex/index.md)
has Euler characteristic eight. The
[suspension of the complex projective plane](../../content/spaces/suspended-complex-projective-plane/index.md)
has Euler characteristic minus one. Their fixed-point proofs use
different constraints on the Lefschetz number. The first uses the
integral relation among four sphere classes, and the second uses the
square operation modulo two. Four copies of the suspension attached
to the first complex give Euler characteristic zero, and the
fixed-point property passes to the wedge.

In the order of the property table this realises
`0111100001111000011`. The space is simply connected, has free
integral homology, has finitely many homeomorphism orbits and is
not homogeneous. The other Euler-zero cases have additional
requirements. In particular, the wedge does not settle any of the
46 homogeneous cases in the first line.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
