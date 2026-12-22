---
name: Dispersion properties of uniform bridge bouquets
kind: transfer
operator: uniform-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic TopologyByExample.LiphamBouquet.uniform X, TopologyByExample.PortBouquet.noCountable X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.not_hasCountableDispersionSet⟩"
---
## Statement

For nonempty $X$, the [uniform bridge bouquet](../operators/uniform-bridge-bouquet.md)
has no countable dispersion set. If $X$ is totally disconnected, the
bouquet is biconnected.

## Proof

Each copy of the tree embeds since projection is a continuous left
inverse. Any countable dispersion set would restrict to one on a copy,
[which is impossible](../spaces/uniform-bridge-tree/has-countable-dispersion-set.md).

The copies cover the bouquet and have the shared apexes in common.
Suppose $X$ is totally disconnected. Every fibre of the projection is
then totally disconnected, so every nontrivial connected subset has
nontrivial connected image. Each such image contains a large set of
apexes for the ultrafilter of the tree. Two large sets meet even after
deleting the distinguished index. The corresponding shared apex belongs
to both original sets. $\blacksquare$
