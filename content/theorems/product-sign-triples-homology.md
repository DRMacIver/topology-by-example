---
name: Homology of products with the nonzero sign triples
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.sign-triple-type]
clauses:
  - [~arg1.path-connected, ~arg1.cardinality-at-most-2-to-c, ~arg2.finite, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.path-connected, ~arg1.cardinality-at-most-2-to-c, ~arg2.finite, ~arg1.finitely-generated-homology, result.finitely-generated-homology]
  - [~arg1.path-connected, ~arg1.cardinality-at-most-2-to-c, ~arg2.finite, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.SignTriples.prod_properties
lean_proof: >-
  ⟨fun _ h _ a ↦ by let := TopologyByExample.PathPreconnectedSpace.pathConnectedSpace (X := X); exact (TopologyByExample.SignTriples.prod_properties h c2).1 a,
   fun _ h _ a ↦ by let := TopologyByExample.PathPreconnectedSpace.pathConnectedSpace (X := X); exact (TopologyByExample.SignTriples.prod_properties h c2).2.1 a,
   fun _ h _ a ↦ by let := TopologyByExample.PathPreconnectedSpace.pathConnectedSpace (X := X); exact (TopologyByExample.SignTriples.prod_properties h c2).2.2 a⟩
---
## Statement

Let $X$ be nonempty and [path connected](../properties/path-connected.md),
with [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).
Let $Y$ be a [finite space](../properties/finite.md) of the homotopy type of the
[nonzero sign triples](../spaces/nonzero-sign-triples/index.md).
Each of the following properties passes from $X$ to $X\times Y$.

* [Torsion-free homology](../properties/torsion-free-homology.md)
* [Finitely generated total homology](../properties/finitely-generated-homology.md)
* [Vanishing Euler characteristic](../properties/euler-characteristic-zero.md)

## Proof

For any commutative ring $R$ we have
$$
H_n(X\times Y;R)\cong H_n(X;R)\oplus H_{n-2}(X;R),
$$
with the negative degrees interpreted as zero. By homotopy invariance
it suffices to take $Y$ to be the sign space.

Use the [two successive open covers](../spaces/nonzero-sign-triples/torsion-free-homology.md)
by contractible sets. The intersection of the second cover is the subspace with
nonzero first coordinate. Its two clopen parts contract to the two
points $(\pm,0,0)$, so taking its product with $X$ gives two copies
of the homology of $X$. The projection adds the two coordinates.
Use their sum and the second coordinate as the new coordinates.

Now apply the [Mayer–Vietoris argument for spheres](sphere-product-homology.md)
twice. At each step the pieces contract in the sign coordinate, and the
map from the intersection in the chosen coordinates is
$(a,b)\mapsto(a,-a)$. Projection onto $X$ splits off the cokernel,
leaving the second summand shifted up one degree. Both the intermediate
intersection and the whole sign space are path connected, giving
the asserted degree-zero groups as well.

The integral splitting preserves torsion-freeness and finite generation
in total. Over the rationals the two copies have the same parity in each
corresponding degree, so the Euler characteristic doubles whenever it
is defined. $\blacksquare$
