---
name: 'No point of a densely resolved midpoint axis has a second countable neighbourhood'
kind: general
concerns:
  properties: [locally-second-countable, semimetrizable, lindelof-sigma, pseudocompact, sigma-compact]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.smallness
---
## Statement

Suppose $E\subseteq(-1,1)$ satisfies the
[Luzin condition](luzin-resolution-sites.md) and meets each nonempty
open subinterval uncountably. No point of the
[midpoint axis](resolved-prism-axis-fixed.md) $A_E$ has a second
countable neighbourhood. The space is not [semimetrizable](../properties/semimetrizable.md). It is
neither [pseudocompact](../properties/pseudocompact.md) nor a
[Lindelöf $\Sigma$-space](../properties/lindelof-sigma.md).

## Proof

The [locus of the obstruction](resolved-prism-transversal-locus.md)
is inherited from the resolution because $A_E$ meets every exceptional
fibre. In the resolution this locus
[consists of the points](resolved-prism-local-countability-locus.md)
over $(t,0,0)$ with $t$ in the closure of $(-1,1)$. The
[semimetric obstruction](resolved-prism-semimetric.md) applies
because $A_E$ contains all the midpoints.

There is a second way to exploit the large set of sites.
The inclusion $A_E\to X_E$ is nullhomotopic since it factors through
the [contractible midpoint section](resolved-prism-midpoint-contractible.md).
Its image meets uncountably many exceptional fibres, so it
[is not metrizable](resolved-prism-subspaces.md).
The criteria for [pseudocompact](resolved-prism-nullhomotopy.md)
and [Lindelöf $\Sigma$](resolved-prism-lindelof-sigma.md) domains
exclude both properties. $\blacksquare$

The [$\sigma$-compact criterion](resolved-prism-sigma-compact.md)
shows in the same way that $A_E$ is not $\sigma$-compact.
