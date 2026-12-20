---
name: Polishness of the marked railway tree
kind: transfer
operator: marked-railway
clauses:
  - [~arg1.completely-metrizable, ~arg1.separable, arg1.finite, result.completely-metrizable]
  - [~arg1.completely-metrizable, ~arg1.separable, arg1.finite, result.separable]
status: lean
lean: TopologyByExample.MarkedRailway.completelyMetrizable
lean_proof: >-
  ⟨fun hc hs ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.MarkedRailway.completelyMetrizable hn),
  fun hc hs ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.MarkedRailway.separable hn)⟩
---
## Statement

The [marked railway tree](../operators/marked-railway.md) over an
infinite Polish space $Z$ is [Polish](../properties/polish.md).

## Proof

Each coordinate piece is a [separable $G_\delta$](../spaces/marker-tree-nat-rigid/completely-metrizable.md)
in its ambient Banach space. The conditions on parent and child coordinates are closed,
since each says either that the child coordinate vanishes or that
the parent coordinate equals a prescribed point. Thus the tree is
a $G_\delta$ in a complete $\ell^1$ space. It is separable since the
closed linear span of the countably many coordinate pieces, each
placed on its own axis, is separable.
