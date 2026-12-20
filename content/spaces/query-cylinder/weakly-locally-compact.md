---
value: false
status: lean
lean: TopologyByExample.QueryCylinder.not_weaklyLocallyCompactSpace
lean_proof: 'fun h ↦ TopologyByExample.QueryCylinder.not_weaklyLocallyCompactSpace (@TopologyByExample.FiniteLower.weaklyLocallyCompact TopologyByExample.QueryCylinder.Point _ h)'
---
If every point had a compact neighbourhood, then the same would hold
in the [finite lower hyperspace](../../theorems/finite-lower-weakly-locally-compact-preservation.md).
This contradicts the [failure at the singleton of the empty word](../finite-lower-query-cylinder/weakly-locally-compact.md).
$\blacksquare$
