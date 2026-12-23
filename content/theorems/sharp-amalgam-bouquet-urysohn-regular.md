---
name: Urysohn, regular and completely regular sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.LiphamAmalgam.both_separation_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.both_separation_transfers X false"
---
## Statement

The [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) over a space $X$ is a [Urysohn space](../properties/urysohn.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property.

## Proof

The model of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), and every subset of its set of ports is closed. The proof for the [sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-urysohn-regular.md) uses only these facts, with ports in place of apexes. So it applies here. $\blacksquare$
