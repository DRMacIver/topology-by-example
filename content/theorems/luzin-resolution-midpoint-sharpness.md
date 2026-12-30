---
name: 'A dense nullhomotopic embedding with nonmetrizable image'
kind: general
concerns:
  properties: [contractible, metrizable, pseudocompact, sigma-compact, lindelof-sigma]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.sharp
---
## Statement

Suppose $E\subseteq[-1,1]$ is uncountable and satisfies the
[Luzin condition](luzin-resolution-sites.md).
The inclusion of the [midpoint section](resolved-prism-midpoint-section.md)
$M_E$ in the compact resolved prism $X_E$ is nullhomotopic,
with dense nonmetrizable image. Thus the
[metrizable-image criterion](resolved-prism-nullhomotopy.md)
cannot hold for arbitrary domains, even for
[locally contractible](resolved-prism-midpoint-local.md)
[strongly Choquet](resolved-prism-midpoint-choquet.md) domains.

## Proof

The inclusion is nullhomotopic since $M_E$ is
[contractible](resolved-prism-midpoint-contractible.md).
Every nonempty open set in $X_E$ contains a point of positive
height by [moving a singleton](resolved-prism-moving-images.md).
All these points belong to $M_E$, which is therefore dense.
The section meets every exceptional fibre, so the
[subspace criterion](resolved-prism-subspaces.md)
rules out metrizability. $\blacksquare$

In particular $M_E$ cannot be [pseudocompact](resolved-prism-nullhomotopy.md),
[$\sigma$-compact](resolved-prism-sigma-compact.md)
or a [Lindelöf $\Sigma$-space](resolved-prism-lindelof-sigma.md).
Each of those domain assumptions would force a metrizable image.
