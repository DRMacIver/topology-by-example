---
name: Density and cellularity of thin bridge products
kind: transfer
operator: thin-bridge-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.ThinProduct.ccc
lean_proof: "⟨(TopologyByExample.ThinProduct.ccc TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).mpr, (TopologyByExample.ThinProduct.ccc TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).mp, (TopologyByExample.ThinProduct.sep TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).mpr, (TopologyByExample.ThinProduct.sep TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).mp⟩"
---
## Statement

For nonempty $X$ the [thin bridge product](../operators/thin-bridge-product.md) is separable exactly when $X$ is, and
satisfies the countable chain condition exactly when $X$ does.

## Proof

Both properties are preserved by taking products with the
[separable tree](../spaces/thin-bridge-tree/separable.md) and by continuous
surjections. Conversely, the open subspace off the apexes projects
continuously onto $X$, and both properties pass to open subspaces. $\blacksquare$
