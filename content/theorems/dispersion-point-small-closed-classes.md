---
name: 'Countable closed classes in spaces with a dispersion point'
kind: general
concerns:
  properties: [has-dispersion-point]
status: lean
lean: TopologyByExample.MinimalCompact.small_dispersion_point
---
## Statement

In a space with a [dispersion point](../properties/has-dispersion-point.md),
every singleton closure contains a nonempty countable closed set of
topologically indistinguishable points.

## Proof

Let $p$ be a dispersion point. If $\overline{\{x\}}\subseteq\{p\}$,
it is a closed singleton. Otherwise take $y\ne p$ in
$\overline{\{x\}}$. A point and any of its specialisations form
a connected pair, so $\overline{\{y\}}\subseteq\{y,p\}$ by total
disconnectedness of $X\setminus\{p\}$. Take a minimal nonempty
closed subset $C$ of this finite closure. Each of its points has
closure $C$, so all are indistinguishable. $\blacksquare$
