---
name: A finite weak homotopy equivalent retract of an Artinian space
kind: general
concerns: {properties: [artinian, finite, t0, aspherical, weakly-contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.finite_weak_retract
---
## Statement

Every [Artinian space](../properties/artinian.md) retracts onto a
finite [T₀](../properties/t0.md) subspace by a weak homotopy
equivalence. The same retraction induces isomorphisms on singular
homology in every degree over every commutative ring.

## Proof

Choose the [retraction for compact Hausdorff tests](artinian-finite-test-retract.md).
The test on a single point joins each point to its image in the
retract. Thus every path component meets the retract, and applying
the retraction to paths shows that distinct components of the retract
remain distinct in the whole space.

The [compact test for homotopy groups](compact-tests-homotopy-groups.md)
gives the isomorphisms in all positive degrees. The inverse images of
principal opens are ultraconnected, so the same map gives the
[singular homology isomorphisms](artinian-finite-homology-retract.md).
$\blacksquare$
