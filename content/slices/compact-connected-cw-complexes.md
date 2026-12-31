---
name: Compact connected CW-complexes
ambient:
- cw-complex
- connected
- compact
properties:
- contractible
- simply-connected
- abelian-fundamental-group
- finite-fundamental-group
- torsion-free-fundamental-group
- aspherical
- h-space
- acyclic
- rationally-acyclic
- trivial-first-homology
- torsion-free-homology
- euler-characteristic-zero
- fixed-point-property
- subsingleton
- dim-at-most-one
- homogeneous
- admits-topological-group-structure
- finitely-many-orbits
- homeomorphism-fixed-point-property
order: 13
sparse:
  witnesses: certificates/compact-connected-cw-complexes/witnesses.json
  allow_unresolved: true
---
Consider nineteen properties of [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complexes](../properties/cw-complex.md).
The properties fall into three groups.

- The seven homotopy and fundamental group properties are
  [contractible](../properties/contractible.md),
  [simply connected](../properties/simply-connected.md),
  [abelian fundamental group](../properties/abelian-fundamental-group.md),
  [finite fundamental group](../properties/finite-fundamental-group.md),
  [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md),
  [aspherical](../properties/aspherical.md), and
  [admits an H-space structure](../properties/h-space.md).
- The six properties concerning homology, Euler characteristic and fixed points are
  [acyclic](../properties/acyclic.md),
  [rationally acyclic](../properties/rationally-acyclic.md),
  [trivial first homology](../properties/trivial-first-homology.md),
  [torsion-free homology](../properties/torsion-free-homology.md),
  [Euler characteristic zero](../properties/euler-characteristic-zero.md), and
  [fixed-point property](../properties/fixed-point-property.md).
- The six properties concerning dimension and symmetry are
  [subsingleton](../properties/subsingleton.md),
  [covering dimension at most one](../properties/dim-at-most-one.md),
  [homogeneous](../properties/homogeneous.md),
  [admits a topological group structure](../properties/admits-topological-group-structure.md),
  [finitely many orbits](../properties/finitely-many-orbits.md), and
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Homogeneity and homology

A [homogeneous compact CW-complex is a manifold without boundary](../theorems/cw-compact-homogeneous-implies-manifold.md).
In the nonempty case a cell of maximal dimension supplies one Euclidean chart, and homogeneity
transports that chart to every point. If there are at least two points,
[acyclicity is impossible](../theorems/topological-manifold-compact-not-subsingleton-implies-not-acyclic.md).
Moreover, a [rationally acyclic example with at least two points must have nonzero first integral homology](../theorems/compact-manifold-trivial-first-homology-not-rationally-acyclic.md).
The [real projective plane](../spaces/real-projective-plane/index.md)
illustrates this distinction.

## Moving every point

A [compact homogeneous CW-complex of Euler characteristic zero admits a
fixed-point-free homeomorphism](../theorems/cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md).
For a nonempty compact connected homogeneous complex there is an exact
criterion. The identity is
[isotopic to a fixed-point-free homeomorphism](../theorems/cw-homogeneous-euler-isotopy.md)
if and only if the Euler characteristic vanishes. The
[criterion holds for all nonempty closed connected manifolds with a CW structure](../theorems/cw-topological-manifold-euler-isotopy.md).
If the Euler characteristic vanishes, a deformation through continuous
self-maps can end [at a fixed-point-free map arbitrarily close to the identity](../theorems/cw-manifold-small-maps.md).

In dimension one rotate the
[circle](../theorems/compact-connected-one-manifold-characterisation.md).
In dimension two a
[compatible differentiable atlas exists](../theorems/compact-surface-smoothing.md),
and for Euler characteristic zero one can
[move every point at every positive time](../theorems/cw-surface-small-isotopies.md).

Every closed topological three-manifold has a
[finite triangulation](../theorems/closed-three-manifold-triangulation.md).
Its [vertex links](../theorems/simplicial-three-manifold-links.md)
allow a [pairing of the faces](../theorems/simplicial-three-manifold-matching.md)
by inclusion in consecutive dimensions. Move points inside each simplex
of the barycentric subdivision, leaving just the vertices fixed.
A second motion slides points along the matched edges. The motions
[never agree at positive time](../theorems/simplicial-three-manifold-slide.md),
so composing the first with the inverse of the second gives
[an isotopy without fixed points at every positive time](../theorems/closed-three-manifold-motion.md).
The entire isotopy can be arbitrarily small.

In dimensions at least four,
[the same criterion holds for isotopies](../theorems/cw-manifold-euler-isotopy-from-dimension-four.md).
One first arranges that the final homeomorphism has just
[finitely many fixed points with affine neighbourhoods](../theorems/manifold-finite-affine-fixed-points.md)
in a common chart. Each contributes
[$+1$ or $-1$](../theorems/manifold-affine-fixed-point-index.md)
to the Lefschetz number. If their sum is zero, one can
[cancel pairs of opposite signs](../theorems/manifold-affine-pair-removal.md)
until no fixed point remains.

One can also study cancellation for a given pair in dimension three.
It is possible to arrange [finitely many affine fixed points](../theorems/three-dimensional-stationary-affine.md),
each stationary throughout the isotopy. For the source and sink
in the [local cancellation argument](../theorems/three-dimensional-prepared-removal.md)
one uses an auxiliary isotopy taking the image of the segment
joining them forward along the segment and stationary near both ends.
The [disk preparation](../theorems/three-dimensional-prepared-disk.md)
changes the map away from those ends. For each prescribed bound $N$
one can arrange that every orbit meets the disk at most three times
in any $N+1$ successive iterates. A continuous function
[orders returns of length at most $N/3$](../theorems/three-dimensional-return-order.md).
If no point returns in one step to a higher point of the same
vertical segment, the [pair can be cancelled](../theorems/three-dimensional-vertical-return.md).
The triangulation argument avoids this extra condition by choosing
the initial motion.

In any dimension, if the manifold admits a real $C^1$ atlas and
$\chi=0$, there is even an
[arbitrarily small isotopy](../theorems/cw-manifold-small-isotopies.md)
starting at the identity and moving every point at every positive time.

The [CW structure](../theorems/closed-three-manifold-cw.md)
and [vanishing Euler characteristic](../theorems/closed-three-manifold-euler.md)
of a closed three-manifold have further consequences. In the nonempty
connected case, trivial first integral homology implies that
[all the integral homology groups are torsion-free](../theorems/closed-three-manifold-torsion-free.md).
A simply connected closed three-manifold
[admits an H-space structure](../theorems/closed-three-manifold-h-space.md).

In positive dimension one can still prescribe a
[meagre set of points to be moved](../theorems/manifold-small-isotopy-meagre.md)
at the end of an arbitrarily small isotopy, even if that set is dense.
This follows from a [theorem on coincidences](../theorems/manifold-generic-coincidences.md)
that requires neither differentiability nor a condition on the Euler characteristic.

For the [eighty-vertex order complex](../spaces/eighty-vertex-order-complex/index.md)
a [permutation of the vertices](../spaces/eighty-vertex-order-complex/homeomorphism-fixed-point-property.md)
suffices. This example is [aspherical](../spaces/eighty-vertex-order-complex/aspherical.md)
and has [the integral homology of a three-sphere](../spaces/eighty-vertex-order-complex/torsion-free-homology.md).

The [six-torus bundle over this complex](../spaces/seifert-torus-bundle/index.md)
is also [aspherical](../spaces/seifert-torus-bundle/aspherical.md)
and has [vanishing first integral homology](../spaces/seifert-torus-bundle/trivial-first-homology.md).
This time [two commuting translations give a class of order two](../spaces/seifert-torus-bundle/results/second-homology.md)
in degree two. A [translation along the fibres](../spaces/seifert-torus-bundle/homeomorphism-fixed-point-property.md)
moves every point of the total space.

A free involution can occur even when the Euler characteristic is nonzero.
The [octagon of pages](../spaces/octagon-of-pages/index.md) is an
[aspherical six-manifold](../spaces/octagon-of-pages/aspherical.md)
of [Euler characteristic $-4$](../spaces/octagon-of-pages/euler-characteristic-zero.md)
with [trivial first homology](../spaces/octagon-of-pages/trivial-first-homology.md)
and [torsion-free integral homology](../spaces/octagon-of-pages/torsion-free-homology.md).
Its [involution](../spaces/octagon-of-pages/homeomorphism-fixed-point-property.md)
exchanges opposite sectors. On their common face $F\times F$ it adds a
half-turn to the angular coordinate on the annuli of the first factor
and fixes the second factor.

The involution [lifts](../spaces/five-letter-surface-bundle/homeomorphism-fixed-point-property.md)
to the [five-letter surface bundle](../spaces/five-letter-surface-bundle/index.md).
Its fibre is a product of ten surfaces, indexed by the triples from
a five-element set. The total space still has
[trivial first homology](../spaces/five-letter-surface-bundle/trivial-first-homology.md),
but two commuting loops exchanged by the monodromy give a
[class of order two in degree two](../spaces/five-letter-surface-bundle/results/second-torsion.md).
Its [Euler characteristic](../spaces/five-letter-surface-bundle/euler-characteristic-zero.md)
is $-4096$.

The [pentagon-heptagon small cover](../spaces/pentagon-heptagon-small-cover/index.md)
is an aspherical four-manifold with the
[fixed-point property](../spaces/pentagon-heptagon-small-cover/fixed-point-property.md).
Its second rational homology has dimension two.
Two [pairs of commuting loops](../spaces/pentagon-heptagon-small-cover/results/edge-loops.md)
determine a basis in which the
[trace of a self-map](../spaces/pentagon-heptagon-small-cover/results/rational-homology.md)
has [even numerator and odd denominator](../theorems/commuting-pairs-trace.md). Thus the degree-two term of
the Lefschetz number cannot cancel the contribution from degree zero.

The [triangle fibre product four-manifold](../spaces/triangle-fibre-product-manifold/index.md)
also has the [fixed-point property](../spaces/triangle-fibre-product-manifold/fixed-point-property.md).
Its [fundamental group](../spaces/triangle-fibre-product-manifold/results/fundamental-group.md)
is infinite and perfect, and every endomorphism of that group is
[trivial or inner](../theorems/triangle-fibre-product-endomorphisms.md).
Consequently each self-map is
[homotopic to a constant or to the identity](../spaces/triangle-fibre-product-manifold/results/self-maps.md).
The two Lefschetz numbers are $1$ and
[$2+\dim_{\mathbb Q}H_2(M;\mathbb Q)$](../spaces/triangle-fibre-product-manifold/euler-characteristic-zero.md),
where $M$ denotes this manifold.

A finite covering can separate the two fixed-point properties.
The [marked triangle cover](../spaces/marked-triangle-cover/index.md)
has [degree $221$ over $M$](../spaces/marked-triangle-cover/results/marking.md).
Its [first homology maps onto $\mathbb Z$](../spaces/marked-triangle-cover/results/first-homology.md),
so it [admits a continuous map without fixed points](../spaces/marked-triangle-cover/fixed-point-property.md).
Yet [every homeomorphism fixes a point](../spaces/marked-triangle-cover/homeomorphism-fixed-point-property.md).
On a further finite cover, a suitable lift has nonzero Lefschetz number.
The key term comes from a
[vertex orbit with stabiliser of order $55$](../spaces/marked-triangle-cover/results/first-trace.md).

There is also a [bundle over $M$](../spaces/permuted-power-bundle/index.md)
with fibre $M^{17}$ in which the factors are permuted by the alternating
group. Its [fifth homology contains an element of order two](../spaces/permuted-power-bundle/results/fifth-homology.md).
The [three possible Lefschetz numbers](../spaces/permuted-power-bundle/results/lefschetz-numbers.md)
are $1$, $\chi(M)$ and $\chi(M)^{18}$. In particular the total space
[has the fixed-point property](../spaces/permuted-power-bundle/fixed-point-property.md).

Changing the base while retaining the fibre $M^{17}$ gives the
[permuted power bundle over a reflected triangle pair](../spaces/reflected-power-bundle/index.md).
Here [first homology vanishes](../spaces/reflected-power-bundle/trivial-first-homology.md)
and [fifth homology contains an element of order three](../spaces/reflected-power-bundle/results/fifth-homology.md).
The base is a [retract with a fixed-point-free homeomorphism](../spaces/reflected-power-bundle/results/motion.md).
Composing the retraction, this homeomorphism and the inclusion gives
a [continuous map without fixed points](../spaces/reflected-power-bundle/fixed-point-property.md).
Yet every homeomorphism of the total space is
[homotopic to the identity](../spaces/reflected-power-bundle/results/homeomorphisms.md)
and hence [fixes a point](../spaces/reflected-power-bundle/homeomorphism-fixed-point-property.md)
by the [nonvanishing of the Euler characteristic](../spaces/reflected-power-bundle/euler-characteristic-zero.md).

The [triple triangle six-manifold](../spaces/triple-triangle-manifold/index.md)
gives the same separation with
[torsion-free integral homology](../spaces/triple-triangle-manifold/torsion-free-homology.md)
and [vanishing first homology](../spaces/triple-triangle-manifold/trivial-first-homology.md).
It uses the same four-dimensional base. Repeating the second coordinate
gives a [section of the projection](../spaces/triple-triangle-manifold/results/retraction.md),
so the motion of the base again gives a
[fixed-point-free self-map](../spaces/triple-triangle-manifold/fixed-point-property.md).
Two [independent permutation labels](../spaces/triple-triangle-manifold/results/labels.md)
on the second triangle group distinguish the three factors. Every
[automorphism of the fundamental group is inner](../spaces/triple-triangle-manifold/results/automorphisms.md),
so every homeomorphism is
[homotopic to the identity](../spaces/triple-triangle-manifold/results/homeomorphisms.md).
Its Lefschetz number equals the
[Euler characteristic](../spaces/triple-triangle-manifold/results/euler.md),
which is negative, so it
[fixes a point](../spaces/triple-triangle-manifold/homeomorphism-fixed-point-property.md).

## Fixed points on H-spaces

A compact connected CW-complex admitting an H-space structure has the
fixed-point property exactly when it is contractible. Indeed,
[noncontractibility forces Euler characteristic zero](../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md),
which [gives a fixed-point-free map](../theorems/cw-compact-connected-h-space-euler-zero-no-fixed-point-property.md).
Conversely, a contractible space is rationally acyclic, so the
[Lefschetz fixed-point theorem](../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md)
applies. This argument requires no homogeneity.

## Homogeneous H-spaces

Multiplication of unit octonions makes the [seven-sphere](../spaces/seven-sphere/index.md)
and [real projective seven-space](../spaces/real-projective-seven-space/index.md)
homogeneous H-spaces. Neither admits a compatible topological group
structure. This obstruction persists on taking the product of
[the sphere](../spaces/circle-cross-seven-sphere/index.md) or
[the projective space](../spaces/circle-cross-real-projective-seven-space/index.md)
with a circle.

There is also a simply connected example with torsion in integral homology.
The [product of the octonion automorphism group with four seven-spheres](../spaces/octonion-automorphism-group-cross-seven-sphere-fourth-power/index.md)
has an element of order two in degree five. Its dimension and third homology
[exclude a topological group structure](../spaces/octonion-automorphism-group-cross-seven-sphere-fourth-power/admits-topological-group-structure.md).
Again the [product with a circle](../spaces/circle-cross-octonion-automorphism-group-cross-seven-sphere-fourth-power/index.md)
is a homogeneous H-space admitting no topological group structure.

## Covering dimension at most one

All eight candidate combinations in covering dimension at most one occur. Such complexes have [finitely many homeomorphism orbits](../theorems/cw-compact-dim1-implies-finitely-many-orbits.md). They include the
[empty space](../spaces/empty-space/index.md), the
[one-point space](../spaces/one-point-space/index.md), the
[closed interval](../spaces/unit-interval/index.md) and the
[circle](../spaces/circle/index.md). The other four illustrate how the
placement of branch points affects fixed points. The
[tadpole](../spaces/tadpole/index.md) and the
[figure-eight](../spaces/figure-eight/index.md) each have a unique branch
point. Locally three arcs meet there in the tadpole and four in the
figure-eight. Every homeomorphism therefore fixes that point.
The [twin-tailed circle](../spaces/twin-tailed-circle/index.md) and
the [theta graph](../spaces/theta-graph/index.md) each admit a homeomorphism
that moves every point.

## When is an aspherical complex a torus?

A nonempty compact connected aspherical CW-complex with abelian
fundamental group has the
[homotopy type of a finite torus](../theorems/cw-abelian-aspherical-torus.md).
A stronger symmetry hypothesis determines its homeomorphism type.
If a compact Hausdorff group acts continuously and transitively,
the complex is [homeomorphic to a finite torus](../theorems/cw-compact-transitive-torus.md)
even without assuming commutativity of the fundamental group.

Indeed, the action forces the
[centre of the fundamental group to have finite index](../theorems/cw-compact-transitive-centre.md).
Torsion-freeness then gives commutativity. On the resulting homotopy
torus one can [average the circle coordinates](../theorems/torus-rigidity-compact-action.md)
to obtain a homeomorphism.

Conversely, translations act transitively on a torus. Thus the existence
of such an action is equivalent to the existence of a
[compatible group law](../theorems/cw-group-iff-torus.md).
For a complex with at least two points one can even recognise this
condition from a single homeomorphism. It suffices to have
[a fixed-point-free homeomorphism with dense orbits and equicontinuous integer powers](../theorems/cw-equicontinuous-motion.md).

## Higher dimensions

A [rationally acyclic compact CW-complex has the fixed-point property](../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).
The [real projective plane](../spaces/real-projective-plane/index.md)
is [rationally acyclic](../spaces/real-projective-plane/rationally-acyclic.md) even though its
[first integral homology group has order two](../spaces/real-projective-plane/trivial-first-homology.md).
Both it and the [two-sphere](../spaces/sphere/index.md) have nonzero Euler
characteristic and fail to be contractible. Neither can be an H-space, since
[a noncontractible compact connected CW H-space has Euler characteristic zero](../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md).

The [oscillating mapping cylinder](../spaces/oscillating-cylinder/index.md)
has a finite cell structure and infinitely many homeomorphism orbits.
Attaching it to a [torus](../spaces/torus/index.md) at a single point gives
[a space homotopy equivalent to the torus](../spaces/torus-oscillating-wedge/index.md)
in which every homeomorphism [fixes the attachment point](../spaces/torus-oscillating-wedge/homeomorphism-fixed-point-property.md),
but [some continuous self-maps have no fixed point](../spaces/torus-oscillating-wedge/fixed-point-property.md).

## Orbits and fixed points

For $Y=\Sigma\mathbb{RP}^2\times S^2$, the product of the
[suspension of the real projective plane](../spaces/suspended-projective-plane/index.md)
and the [two-sphere](../spaces/sphere/index.md), four spaces retract by
deformation onto $Y$. They agree on the first seventeen properties.
Only simple connectivity, the three fundamental group conditions and
trivial first homology hold among those seventeen. All four combinations
of the last two properties occur.

| Space | Finitely many homeomorphism orbits | Every homeomorphism has a fixed point |
| --- | --- | --- |
| [Cylinder on $Y$](../spaces/suspended-projective-plane-cross-sphere-cylinder/index.md) | Yes | No |
| [$Y$ with an arc attached](../spaces/suspended-projective-plane-cross-sphere-stick/index.md) | Yes | Yes |
| [$Y$ with one oscillating cylinder attached](../spaces/suspended-projective-plane-cross-sphere-oscillating-wedge/index.md) | No | Yes |
| [Cylinder on $Y$ with two oscillating cylinders attached](../spaces/suspended-projective-plane-cross-sphere-paired-cylinders/index.md) | No | No |
