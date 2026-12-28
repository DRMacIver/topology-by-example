---
name: 'Dense isolated points in submaximal spaces with a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [submaximal, sigma-locally-finite-pi-base]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_sigmaLocallyFinitePiBase
---
## Statement

Every [submaximal](../properties/submaximal.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Suppose a nonempty open subspace contained no isolated points.
It inherits [submaximality](subspace-submaximal.md) and the
[condition on the $\pi$-base](sigma-locally-finite-pi-base-open-subspace.md).
It is [$T_{1/2}$](submaximal-implies-t-half.md), hence $T_0$.
It would therefore be
[ω-resolvable](sigma-locally-finite-pi-base-t0-crowded-imply-omega-resolvable.md)
and in particular [resolvable](omega-resolvable-implies-resolvable.md),
[impossible for a nonempty submaximal space](resolvable-submaximal-implies-empty.md).
$\blacksquare$
