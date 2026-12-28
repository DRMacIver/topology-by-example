---
name: Nowhere dense singletons in compact subsets of nodec almost P-spaces
kind: general
concerns: {properties: [nodec, almost-p-space, compact]}
status: lean
lean: TopologyByExample.NodecSpace.finite_nowhereDense_singletons
---
## Statement

In a [nodec](../properties/nodec.md)
[almost P-space](../properties/almost-p-space.md), each
[compact](../properties/compact.md) subset contains only finitely
many points whose singletons are nowhere dense in the ambient space.

## Proof

Otherwise choose a countably infinite set of such points in the
compact set. As a countable union of nowhere dense singletons this set
is meagre. Since the space is [Baire](nodec-almost-p-space-imply-baire.md), the set is
[nowhere dense](baire-almost-p-space-meagre-nowhere-dense.md),
hence closed and [discrete](nodec-iff-nowhere-dense-discrete.md).
It would be compact and discrete, contradicting its infinitude.
$\blacksquare$
