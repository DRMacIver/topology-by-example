---
name: A dimension bound from one exceptional point
kind: implication
hypotheses: [compact, alexandrov, collectionwise-hausdorff, ~nontrivial-point-stabilizers]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PointStabilizers.dimension
---
## Statement

A [compact](../properties/compact.md)
[Alexandrov](../properties/alexandrov.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
has [dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a point $p$ with trivial stabilizer. Away from $p$ no two
distinct points are indistinguishable, since interchanging them would
fix $p$. Any point closure missing $p$ is therefore compact and T₀,
so it contains a closed point. It follows that the least open
neighbourhoods of $p$ and of the closed points cover the space.

The least open neighbourhoods of distinct closed points are disjoint.
Indeed, each such pair is a closed discrete set and admits disjoint
open neighbourhoods. Thus the cover just obtained has multiplicity
at most two.

Given a finite open cover, assign each of these least neighbourhoods
to one member containing its centre. For each member, take the union
of the neighbourhoods assigned to it. This gives an open shrinking
which still covers the space and has multiplicity at most two.
