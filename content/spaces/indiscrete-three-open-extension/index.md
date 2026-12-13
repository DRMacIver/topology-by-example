---
name: Open extension of the three-point indiscrete space
construction:
  operator: open-extension
  args: [indiscrete-three]
lean:
  type: "TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)"
  module: TopologyByExample.Operators.CoreExtensionTransfers
forms:
  subject: the open extension of the three-point indiscrete space
---
## Definition

The space is the [open extension](../../operators/open-extension.md) of the [three-point indiscrete space](../indiscrete-three/index.md): the four-point set $\{0, 1, 2, p\}$ whose open sets are $\emptyset$, $\{0, 1, 2\}$ and $\{0, 1, 2, p\}$.

## Description

The three-point indiscrete space is [biconnected](../indiscrete-three/biconnected.md), while its open extension is [not biconnected](biconnected.md).
