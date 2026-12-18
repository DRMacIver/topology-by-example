---
name: Local injective paths in real vector spaces
kind: implication
hypotheses: [real-tvs-topology]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.RealVectorTopologySpace.local_arc
cross_ids:
  pi-base: [T000926]
---
## Statement

Every real topological vector space is locally injectively path connected.

## Proof

Translates of open balanced neighbourhoods of zero form a basis of
star-shaped open sets. Fix two distinct points of one such set, and
take the linear span of the two points and a centre of the set.

Choose a basis of this span. The resulting linear parametrisation from
a Euclidean space is continuous and injective. The inverse image of
the open set is star-shaped about the preimage of the centre, so it
is path connected. In this Hausdorff subspace we can erase loops to
join the two preimages by an injective path. Its image under the
parametrisation gives the required injective path.
$\blacksquare$
