---
name: 'A zero-set diagonal with countable extent and no coarser metric'
order: 22
status: lean
lean: TopologyByExample.IsolatedTwins.counterexample
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.2 and the following paragraph, author copy pp. 4–5'
    note: 'Buzyakova’s positive result assumes countable extent of the square. The example addresses the stated weakening.'
---
## Statement

There is a first countable, locally compact Tychonoff space
that is ultranormal and countably paracompact, has countable
extent and a zero-set diagonal, and is not submetrizable.

## Proof

In the [open construction](open-construction.md) take all
reserved codes for $A$. The [clopen cuts](cuts.md) give first
countability and, together with Hausdorffness,
[complete regularity](../../../theorems/zero-dimensional-implies-completely-regular.md).
Openness gives [local compactness](../values/locally-compact.md).
The [diagonal is a zero set](zero-set.md).

Selectivity gives [ultranormality](../values/ultranormal.md),
[countable paracompactness](../values/countably-paracompact.md)
and [countable extent](../values/countable-extent.md).
Since $|A|=\mathfrak c$, the [compression criterion](compression.md)
rules out any coarser metrizable topology. The
[square fails countable extent](square-extent.md). $\blacksquare$
