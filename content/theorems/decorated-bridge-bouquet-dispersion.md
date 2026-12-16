---
name: Dispersion properties of decorated bridge bouquets
kind: transfer
operator: decorated-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X, TopologyByExample.LiphamBouquet.richCountable X⟩"
---
## Statement

For nonempty $X$, the [decorated bridge bouquet](../operators/decorated-bridge-bouquet.md)
has no countable dispersion set. For totally disconnected $X$ it is biconnected.

## Proof

The original tree embeds in each copy, so a countable dispersion set
would [restrict to one there](../spaces/uniform-bridge-tree/has-countable-dispersion-set.md).
Any nonempty clopen subset of the enlarged tree meets the original tree.
Indeed, a nonempty clopen trace on the fresh fan meets a mark. Thus the
enlarged tree is connected.

Fold the fresh fan onto the chosen row. This continuous map has fibres
of at most two points and is one-to-one over every apex, since $q$ is
marked. Every nontrivial connected subset therefore has nontrivial
connected image and contains a large set of apexes. The
[shared apex argument](uniform-bridge-bouquet-dispersion.md) applies. $\blacksquare$
