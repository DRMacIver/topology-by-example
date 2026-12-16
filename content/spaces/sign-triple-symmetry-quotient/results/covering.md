---
name: The action gives an eight-sheeted covering
status: lean
lean: TopologyByExample.SignSymmetries.covering
order: 1
---
## Statement

The projection from the cube of the
[space of nonzero sign triples](../../nonzero-sign-triples/index.md)
onto the [dihedral quotient](../index.md) is a covering with eight
sheets. The group acts freely and transitively on each fibre.

## Proof

The third generator interchanges the other two by conjugation, so each
group element acts by first applying the third generator or leaving the
point alone and then independently choosing whether to reverse each of
the first two triples. The eight choices are distinct since no nonzero
sign triple equals its own negative.

Around each entry of $(x,y,z)$ take an open neighbourhood disjoint from
its negative, as in the [antipodal double covering](../../antipodal-sign-triples/results/double-covering.md).
If a translate of the product of these neighbourhoods meets it, the
third coordinate rules out interchange and the first two then rule out
the separate sign reversals. Thus the eight translates are pairwise
disjoint. The projection is open since the saturation of an open set is
a union of its translates under homeomorphisms. Each translate therefore
maps homeomorphically onto the image of the product neighbourhood.
$\blacksquare$
