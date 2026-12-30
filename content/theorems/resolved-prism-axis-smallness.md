---
name: 'No point of a densely resolved midpoint axis has a second countable neighbourhood'
kind: general
concerns:
  properties: [locally-second-countable, semimetrizable, lindelof-sigma, pseudocompact, sigma-compact]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.every_locus
---
## Statement

Suppose $E\subseteq(-1,1)$ satisfies the
[Luzin condition](luzin-resolution-sites.md) and meets each nonempty
open subinterval uncountably. No point of the
[midpoint axis](resolved-prism-axis-fixed.md) $A_E$ has a second
countable neighbourhood. The space is not semimetrizable. It is
neither pseudocompact nor a Lindelöf $\Sigma$-space.

## Proof

The [locus of the obstruction](resolved-prism-transversal-locus.md)
is inherited from the resolution because $A_E$ meets every exceptional
fibre. In the resolution this locus consists of the points over the
closure of the [region of sites](luzin-resolution-placement.md),
which is the full interval here. The
[semimetric obstruction](resolved-prism-semimetric.md) applies
because $A_E$ contains all the midpoints.

There is a second way to exploit the large set of sites.
The inclusion $A_E\to X_E$ is nullhomotopic since it factors through
the [contractible midpoint section](resolved-prism-midpoint-contractible.md).
Its image meets uncountably many exceptional fibres, so it
[is not metrizable](resolved-prism-subspaces.md).
The criteria for [pseudocompact](resolved-prism-nullhomotopy.md)
and [Lindelöf $\Sigma$](resolved-prism-lindelof-sigma.md) domains
exclude both properties. This also rules out $\sigma$-compactness.
$\blacksquare$
