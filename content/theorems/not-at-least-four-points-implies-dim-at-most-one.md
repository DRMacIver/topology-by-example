---
name: Spaces with at most three points have covering dimension at most one
kind: implication
hypotheses: [~at-least-four-points]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.SmallHomotopy.dimension
---
## Statement

A space with fewer than [four points](../properties/at-least-four-points.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given a finite open cover, keep a minimal subcover and replace every
discarded member by the empty set. Each retained member contains a
point in no other retained member, since otherwise it could have been
discarded. If three retained members shared a common point, their
three private points together with the common point would give four
distinct points. Thus the shrinking has multiplicity at most two.
$\blacksquare$
