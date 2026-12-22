---
name: A finite retract preserving singular homology of an Artinian space
kind: general
concerns: {properties: [artinian, finite, t0, ultraconnected]}
status: lean
lean: TopologyByExample.ArtinianSpace.finite_homology_retract
---
## Statement

Every [Artinian space](../properties/artinian.md) admits a retraction
onto a finite [T₀](../properties/t0.md) subspace inducing isomorphisms
on singular homology in every degree over every commutative ring.

## Proof

Take the [finite retract](artinian-finite-test-retract.md) $r:X\to S$.
For each smallest open neighbourhood $U$ in $S$, both $U$ and its
inverse image are nonempty ultraconnected Alexandrov spaces.

Every continuous self-map of such a space induces the identity on
homology. Indeed a singular cycle is supported in a compact set, the
union of the images of its finitely many simplices. This compact set
and its image under the map lie together in one principal open set,
since the principal opens form a directed cover. Such an open set
contracts to its defining point, so on the support the map is homotopic
to the inclusion. Consequently any continuous map between two such
spaces induces isomorphisms, with inverses induced by a constant map
in the opposite direction.

The comparison therefore holds over each principal open. Proceed by
induction on the size of an open subset $V$ of $S$. The empty case
is immediate. If $V$ is nonempty and not principal, take a point of
$V$ whose principal open is maximal in $V$. Removing this point leaves
a proper open subset by T₀ and maximality. That subset and the chosen
principal open cover $V$, and their intersection is smaller than $V$.
Apply the induction hypothesis and compare the Mayer–Vietoris sequences
of this cover and its inverse image. The five lemma gives the result
over $V$, in particular over $S$.
$\blacksquare$
