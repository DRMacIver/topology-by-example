---
name: Density and cellularity of thin rim products
kind: transfer
operator: thin-rim-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.ThinProduct.ccc
lean_proof: "⟨(TopologyByExample.ThinProduct.ccc TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size).mpr, (TopologyByExample.ThinProduct.ccc TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size).mp, (TopologyByExample.ThinProduct.sep TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size).mpr, (TopologyByExample.ThinProduct.sep TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size).mp⟩"
---
## Statement

For nonempty $X$ the [thin rim product](../operators/thin-rim-product.md) is separable exactly when $X$ is, and
satisfies the countable chain condition exactly when $X$ does.

## Proof

Both properties are preserved by taking products with the
[separable tree](../spaces/thin-rim-tree/separable.md) and by continuous
surjections. Conversely, the open subspace off the apexes projects
continuously onto $X$, and both properties pass to open subspaces. $\blacksquare$
