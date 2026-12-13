---
name: One-point compactification of the Wilansky coherence space
construction:
  operator: one-point-compactification
  args: [wilansky-coherence-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: the one-point compactification of the Wilansky coherence space
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[Wilansky coherence space](../wilansky-coherence-space/index.md).

## Description

Although the Wilansky coherence space is coherent, its one-point compactification is
[not coherent](coherent.md): the open compact subsets $\mathbb{N} \cup \{\omega_0\}$ and
$X^* \setminus \{\omega_0\}$ are saturated and compact, yet their intersection $\mathbb{N}$ is an
infinite discrete open set and therefore not compact.
