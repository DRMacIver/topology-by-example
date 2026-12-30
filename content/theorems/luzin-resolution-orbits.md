---
name: 'Choosing a Luzin resolution with infinitely many orbits'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [finitely-many-orbits, finite-cantor-bendixson-rank, locally-second-countable, scattered]
status: lean
lean: TopologyByExample.LuzinResolution.infiniteOrbits
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
Choose the [Luzin sites](luzin-resolution-sites.md) in a
[resolved prism](resolved-prism.md) so that the
[singleton components of the locus without second countable neighbourhoods](luzin-resolution-prescribe.md)
form a copy of the
[countable ordinal interval of infinite rank](../spaces/countable-infinite-rank-ordinal/index.md).
Such a choice is possible and the resulting prism has infinitely
many orbits under its homeomorphism group.

## Proof

The chosen ordinal interval is nonempty, compact, metrizable
and zero-dimensional. Indeed it is a countable closed initial
interval of the countable ordinals, with a countable basis of
clopen intervals. Apply the [realization theorem](luzin-resolution-realize.md).

The copy of the ordinal interval is preserved by every
self-homeomorphism of the prism. If the prism had finitely many
orbits, [so would this invariant subspace](orbits-invariant-subspace.md).
It is scattered, so its Cantor–Bendixson rank would then be
[finite](scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank.md).
This contradicts the [choice of interval](../spaces/countable-infinite-rank-ordinal/finite-cantor-bendixson-rank.md).
$\blacksquare$
