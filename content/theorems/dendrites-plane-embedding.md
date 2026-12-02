---
name: Every dendrite embeds in the plane
kind: general
status: lean
lean: TopologyByExample.DendriteSpace.exists_plane_embedding
references:
- source: nadler-continuum-theory
  locator: 10.37, pp. 181–185
---
## Statement

Every [dendrite](dendrite-hereditary-unicoherence.md) has a closed topological
embedding into $\mathbb R^2$.

## Proof

Use the successive finite arc hulls of a dense sequence, starting with a
singleton, and their uniformly convergent first-point retractions.
Embed the initial singleton at the origin. Maintain an embedding of each
finite hull whose image is contained in finitely many affine lines.

Suppose the next source step adds an arc at a gate $p$. Choose a direction
$(1,s)$ parallel to none of the finitely many old lines. Each old line
through the image of $p$ then meets the new ray only at that point.
Every old line not through it misses a sufficiently small neighbourhood
of it. A short initial segment of the ray consequently meets the old
image only at the gate and has any prescribed small diameter. Parametrize
the new source arc by this segment and glue to the unchanged old map.
The result is a continuous injection, and adding the new segment's line
retains a finite line cover.

As in the [universality criterion](branching-dendrite-universality.md),
compose these finite-hull embeddings with the source retractions.
Any such map can be approximated arbitrarily closely by maps from later
hulls, with arbitrarily small fibres. The
[small-fibre embedding criterion](small-fiber-embedding-criterion.md)
then constructs an actual closed plane embedding. It applies also to
a singleton dendrite. $\blacksquare$
