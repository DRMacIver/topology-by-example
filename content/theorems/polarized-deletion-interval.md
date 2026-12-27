---
name: 'Polarized partitions without single selections after countable deletions'
kind: general
concerns:
  properties: [omega-rothberger, rothberger]
status: lean
lean: TopologyByExample.PolarizedCovers.deletion_interval
---
## Statement

The [unit interval with countable deletions](../spaces/deletion-interval/index.md)
has the [polarized partition relation](polarized-omega-covers.md)
for $\omega$-covers but is not
[$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

The original interval is compact, so the
[countable-deletion theorem](polarized-countable-deletions.md) gives
the partition relation. Every relatively open interval remains open
in the finer topology. Thus the sequence of covers by short intervals
from the [ordinary unit interval](polarized-omega-interval.md) still
rules out the Rothberger property, which
[would follow from single $\omega$-selections](omega-rothberger-implies-rothberger.md). $\blacksquare$
