---
name: 'Property D in σ-discrete collectionwise Hausdorff Moore spaces'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.separates_in_moore
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Moore space](../properties/moore-space.md) that is a countable union
of discrete subspaces has [property D](property-d-pseudonormality.md).

## Proof

Refine each discrete subspace to countably many closed discrete
pieces using the [stars of a development](normal-sigma-discrete-cwh-moore-metrizable.md).
Indeed, at stage $n$ take those points of the subspace whose stars
meet it only at the point itself. These sets cover the subspace.
Any member of the $n$th cover meets the $n$th piece in at most one
point, so outside that piece one can delete the possible point of
intersection to obtain an open neighbourhood missing it. This gives a
[countable closed discrete cover](closed-discrete-cover-property-d.md)
of the space, as required. $\blacksquare$
