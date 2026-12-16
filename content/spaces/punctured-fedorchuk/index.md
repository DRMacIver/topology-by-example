---
name: 'Punctured Fedorchuk compactum'
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle07
forms:
  subject: 'the punctured Fedorchuk compactum'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Delete a nonisolated point $p$ from [Fedorchuk’s compactum](../fedorchuk-compactum/index.md), giving the remainder its subspace topology.

## Description

The puncture destroys [compactness](compact.md) but preserves [countable compactness](countably-compact.md).
