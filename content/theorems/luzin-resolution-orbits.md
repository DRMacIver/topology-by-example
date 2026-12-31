---
name: 'Choosing a Luzin resolution with infinitely many orbits'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [finitely-many-orbits, finite-cantor-bendixson-rank, locally-second-countable, scattered]
status: lean
lean: TopologyByExample.LuzinResolution.exists_infiniteOrbits
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
There is an uncountable $E\subseteq[-1,1]$ satisfying the
[Luzin condition](luzin-resolution-sites.md) such that, in the
[resolved prism](resolved-prism.md) $X_E$, the
[subspace $S(X_E)$ of singleton components](luzin-resolution-prescribe.md)
of the locus without second countable neighbourhoods is homeomorphic to the
[countable ordinal interval of infinite rank](../spaces/countable-infinite-rank-ordinal/index.md),
and $X_E$ has infinitely many orbits under its homeomorphism group.

## Proof

The chosen ordinal interval is nonempty, compact, metrizable
and zero-dimensional. Indeed it is a countable closed initial
interval of the countable ordinals, with a countable basis of
clopen intervals. Apply the [realization theorem](luzin-resolution-realize.md).

Every self-homeomorphism of $X_E$ preserves the locus of points
without second countable neighbourhoods, and permutes the connected
components of that locus. It therefore carries $S(X_E)$ onto itself.
If the prism had finitely many
orbits, [so would this invariant subspace](orbits-invariant-subspace.md).
It is scattered, so its Cantor–Bendixson rank would then be
[finite](scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank.md).
This contradicts the [choice of interval](../spaces/countable-infinite-rank-ordinal/finite-cantor-bendixson-rank.md).
$\blacksquare$
