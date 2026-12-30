---
name: Failure of countable paracompactness under CH
status: lean
lean: TopologyByExample.PrefixLayers.Example.not_paracompact
axioms: [ch]
order: 20
---
## Statement

Under CH the space is neither countably paracompact nor normal.

## Proof

The tips are closed and discrete. Under CH their cardinality is the
continuum. The space has the
[countable chain condition](../countable-chain-condition.md).
It is first countable since this holds on the open layers and each
tip has its countable tail base. In particular it has countable
π-character. Apply the bounds for
[countable paracompactness](../../../theorems/countably-paracompact-ccc-countable-pi-character-small-extent.md)
and [normality](../../../theorems/normal-ccc-countable-pi-character-small-extent.md).
$\blacksquare$
