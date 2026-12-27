---
name: 'Continuous maps and the Katětov order'
order: 7
status: lean
lean: TopologyByExample.IdealPoint.System.continuous_lift
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Section 7, p. 12'
---
## Statement

Let $f:D\to E$ and extend it to $Z(\mathcal I)\to Z(\mathcal J)$
by sending the extra point to the extra point. This extension is
continuous exactly when $f^{-1}(B)\in\mathcal I$ for every
$B\in\mathcal J$. Such a map witnesses the Katětov inequality
$\mathcal J\le_K\mathcal I$.

## Proof

The inverse image of a neighbourhood omitting $B$ omits precisely
$f^{-1}(B)$. Open sets of labels always have open inverse images. $\blacksquare$
