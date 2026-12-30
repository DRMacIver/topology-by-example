---
name: Failure of countable paracompactness and normality under CH
status: lean
lean: TopologyByExample.PrefixLayers.Example.ch_failures
axioms: [ch]
order: 20
---
## Statement

Under CH the space is neither countably paracompact nor normal.

## Proof

The tips are closed and discrete. Under CH their cardinality is the
continuum. The space has the
[countable chain condition](../countable-chain-condition.md).
It is first countable since the
[Suslin double arrow is](../../suslin-double-arrow/first-countable.md) and each
tip has its countable tail base. In particular it has countable
π-character. Apply the bounds for
[countable paracompactness](../../../theorems/ccc-pi-character-countably-paracompact-extent.md)
and [normality](../../../theorems/ccc-pi-character-normal-extent.md).
$\blacksquare$
