---
property: compact-open-homeo-group
when: [large-sample]
value: false
status: lean
lean: TopologyByExample.TwinPatches.Carrier.not_compact_open
lean_proof: 'TopologyByExample.TwinPatches.Carrier.not_compact_open D h_large_sample'
---
The carrier is nondiscrete since it [fails complete normality](completely-normal.md).
It is a Baire space by [local compactness](locally-compact.md) and
[Hausdorffness](t2.md), and sequential by [first countability](first-countable.md).
Since it is also [locally countable](locally-countable.md), the
[compact-open group criterion](../../../theorems/locally-countable-sequential-baire-compact-open-implies-compact.md)
would force compactness if the homeomorphism group were a topological
group in the compact-open topology. But the carrier is
[not Lindelöf](lindelof.md). $\blacksquare$
