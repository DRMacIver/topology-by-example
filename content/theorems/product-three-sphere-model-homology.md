---
name: Homology of products with a finite model of the three-sphere
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.three-sphere-type]
clauses:
  - [~arg1.path-connected, ~arg1.cardinality-at-most-2-to-c, ~arg2.finite, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.path-connected, ~arg1.cardinality-at-most-2-to-c, ~arg2.finite, ~arg1.finitely-generated-homology, result.finitely-generated-homology]
status: lean
lean: TopologyByExample.ThreeSphere.prod_properties
lean_proof: >-
  ⟨fun _ h _ a ↦ by let := TopologyByExample.PathPreconnectedSpace.pathConnectedSpace (X := X); exact (TopologyByExample.ThreeSphere.prod_properties h c2).1 a,
   fun _ h _ a ↦ by let := TopologyByExample.PathPreconnectedSpace.pathConnectedSpace (X := X); exact (TopologyByExample.ThreeSphere.prod_properties h c2).2 a⟩
---
## Statement

Let $X$ be nonempty and [path connected](../properties/path-connected.md),
with [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).
Let $Y$ be a [finite space](../properties/finite.md) of the homotopy type of the
[two-pole extension $M$ of the nonzero sign triples](../spaces/two-pole-sign-triples/index.md).
Each of the following properties passes from $X$ to $X\times Y$.

* [Torsion-free homology](../properties/torsion-free-homology.md)
* [Finitely generated total homology](../properties/finitely-generated-homology.md)

## Proof

We show that
$$
H_n(X\times Y;\mathbb Z)\cong H_n(X;\mathbb Z)\oplus H_{n-3}(X;\mathbb Z),
$$
with the negative degrees interpreted as zero. By homotopy invariance
it suffices to take $Y=M$.

The complements of the two poles of $M$ are open and
[contractible](open-extension-contractible.md), and they meet in the space
$\Sigma$ of nonzero sign triples. By the
[splitting for products with $\Sigma$](product-sign-triples-homology.md),
$$
H_n(X\times\Sigma;\mathbb Z)\cong H_n(X;\mathbb Z)\oplus H_{n-2}(X;\mathbb Z),
$$
where the first coordinate is induced by the projection onto $X$.
Now apply the [Mayer–Vietoris argument for spheres](sphere-product-homology.md)
once more. The two pieces of $X\times M$ contract onto $X$, and in the chosen
coordinates the map from the homology of the intersection is
$(a,b)\mapsto(a,-a)$. Projection onto $X$ splits off its cokernel, and its
kernel $H_{n-2}(X;\mathbb Z)$ appears in degree $n+1$. Since $X$ and
$M$ are [path connected](two-pole-extension-path-connected.md), so is $X\times M$,
and the formula also holds in degree zero.

A direct sum of two torsion-free groups is torsion-free. If the total
homology of $X$ is finitely generated, then so is that of $X\times M$,
which consists of two copies of it. $\blacksquare$
