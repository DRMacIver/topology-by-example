---
name: 'The nullhomotopy criterion for Lindelöf Σ spaces'
kind: general
concerns:
  properties: [lindelof-sigma, sigma-compact, metrizable, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.lindelofSigma_null_iff
---
## Statement

For any [Lindelöf $\Sigma$-space](../properties/lindelof-sigma.md)
$M$ and any [resolved prism](resolved-prism.md) with
[Luzin sites](luzin-resolution-sites.md), a continuous map
$f:M\to X_E$ is nullhomotopic if and only if its image is metrizable.
This extends the [$\sigma$-compact case](resolved-prism-sigma-compact.md).

## Proof

Apply [fibre stability](resolved-prism-lindelof-sigma-stability.md)
to a nullhomotopy with parameter $[0,1]$. Outside a countable
set of sites, each exceptional fibre met initially must contain
the final constant value. At most one fibre can contain it.
Thus $f[M]$ meets only countably many exceptional fibres.
The [subspace criterion](resolved-prism-subspaces.md)
gives metrizability.

Conversely, a metrizable image meets only countably many
exceptional fibres. [Moving the image](resolved-prism-moving-images.md)
to positive height and contracting there works for arbitrary
domains. $\blacksquare$
