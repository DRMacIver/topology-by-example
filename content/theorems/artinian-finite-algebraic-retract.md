---
name: An Artinian space and its finite retract have the same algebraic properties
kind: general
concerns:
  properties: [artinian, finite, t0, connected, path-connected, simply-connected, aspherical,
    weakly-contractible, abelian-fundamental-group, finite-fundamental-group,
    finitely-generated-fundamental-group, torsion-free-fundamental-group, acyclic,
    rationally-acyclic, torsion-free-homology, trivial-first-homology, finitely-generated-homology,
    euler-characteristic-zero, fixed-point-property, dim-at-most-one, h-space, contractible,
    pointed-contractions]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_algebraic_retract
---
## Statement

Every [Artinian space](../properties/artinian.md) $X$ has a finite
[T₀](../properties/t0.md) retract $S$ agreeing with it on all the
following properties.

* Emptiness, connectedness and path connectedness.
* Simple connectivity, asphericity and weak contractibility.
* Commutativity, finiteness, finite generation and torsion-freeness
  of the fundamental groups at every basepoint.
* Integral and rational acyclicity, vanishing of first integral
  homology, torsion-freeness and finite generation of total integral
  homology, and vanishing Euler characteristic.

They have the same covering dimension. Moreover $S$ inherits the
[fixed-point property](../properties/fixed-point-property.md),
[contractibility](../properties/contractible.md),
[pointed contractions at every point](../properties/pointed-contractions.md)
and the existence of an [H-space structure](../properties/h-space.md).

## Proof

Use the [finite weak homotopy equivalent retract](artinian-finite-weak-retract.md).
The retraction induces bijections on path components, isomorphisms
of homotopy groups at every point, and isomorphisms of all the
homology groups in question. Both spaces are Alexandrov, hence locally
path connected. Components therefore coincide with path components.
The homotopy comparisons give all the conditions on fundamental groups,
simple connectivity and asphericity. Weak contractibility is equivalent
to simple connectivity together with asphericity. The homology
isomorphisms preserve finite generation and torsion as well as each
rational Betti number, so they also preserve vanishing of the Euler
characteristic.

Write $i$ for the inclusion and $r$ for the retraction. If $X$ has
the fixed-point property and $f:S\to S$ is continuous, a fixed point
of $i\circ f\circ r$ maps under $r$ to a fixed point of $f$.
Contractions restrict by applying $r$ to the homotopy on $S$, preserving
any fixed basepoint in $S$.

For a dimension bound, pull a finite open cover back along $r$, shrink
it on $X$, then restrict to $S$. This does not increase multiplicity.
Conversely, given a finite open cover of $X$, the inverse image of
each principal open in $S$ lies in some cover member, since this
inverse image is ultraconnected. Group the principal opens according
to those choices, shrink the resulting cover of $S$, and pull back.

Finally suppose $X$ is an H-space. The path component of the unit is
itself an Artinian H-space. Its image under $r$ is a path component
of $S$, since each point of $X$ is joined to its image in $S$.
This component is a [compact retract](artinian-h-space-compact-retract.md),
so it is contractible and hence [admits an H-space structure](finitely-many-open-sets-contractible-implies-h-space.md).
Since the component is clopen, extend multiplication to $S$ by
returning the first argument when it lies outside the component and
the second when only the second lies outside. The two unit homotopies
extend by the identity on the complement.
$\blacksquare$
