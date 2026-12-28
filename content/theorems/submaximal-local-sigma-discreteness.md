---
name: A local criterion for σ-discreteness in submaximal spaces
kind: general
concerns:
  properties: [submaximal, sigma-discrete]
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_local
---
## Statement

A [submaximal](../properties/submaximal.md) space is
[σ-discrete](../properties/sigma-discrete.md) if every point has
a σ-discrete neighbourhood.

## Proof

Take a maximal pairwise disjoint family of nonempty open σ-discrete
sets. Such a family exists by Zorn's lemma, since a union along
a chain of such families is again one. Its union is dense, since
every nonempty open set contains a nonempty open subset of a
σ-discrete neighbourhood.

For each member of the family choose a sequence of discrete sets
covering it. For each $n$, the union of all the $n$th sets is discrete
since the members of the family are disjoint and open. The complement
of the union of the original family is nowhere dense, hence
[discrete](nodec-iff-nowhere-dense-discrete.md) by the
[nodec property](submaximal-implies-nodec.md). This gives one more
discrete set to complete the cover. $\blacksquare$
