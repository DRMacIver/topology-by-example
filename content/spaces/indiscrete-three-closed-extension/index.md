---
name: Closed extension of the three-point indiscrete space
construction:
  operator: closed-extension
  args: [indiscrete-three]
lean:
  type: "TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)"
  module: TopologyByExample.Operators.CoreExtensionTransfers
forms:
  subject: the closed extension of the three-point indiscrete space
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md) of the [three-point indiscrete space](../indiscrete-three/index.md): the four-point set $\{0, 1, 2, p\}$ whose open sets are $\emptyset$, $\{p\}$ and $\{0, 1, 2, p\}$.

## Description

The three-point indiscrete space is [biconnected](../indiscrete-three/biconnected.md), while its closed extension is [not biconnected](biconnected.md).
