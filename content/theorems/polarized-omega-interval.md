---
name: 'Polarized partitions without single selections on the unit interval'
kind: general
concerns:
  properties: [omega-rothberger, rothberger, sigma-compact]
status: lean
lean: TopologyByExample.PolarizedCovers.interval
references:
- source: tsaban-2003-selection-milestone
  locator: 'Problem 14.2, p. 19 of arXiv:math/0312182'
---
## Statement

The [unit interval](../spaces/unit-interval/index.md) has the
[polarized partition relation](polarized-omega-covers.md) for
$\omega$-covers but is not
[$\omega$-Rothberger](../properties/omega-rothberger.md).
Thus [single selections imply the partition relation](polarized-omega-single.md)
and the converse fails even for compact sets of reals.

## Proof

The interval is compact, so the
[$\sigma$-compact case](polarized-sigma-compact.md) gives the partition
relation. The $\omega$-Rothberger property would imply the ordinary
[Rothberger property](omega-rothberger-implies-rothberger.md).
In inning $n$ take the cover by all relative open intervals of
length at most $2^{-n-2}$. One choice per inning has total length at
most $1/2$, so cannot cover the unit interval. $\blacksquare$
