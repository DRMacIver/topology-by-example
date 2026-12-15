---
name: Contractible linearly orderable spaces are completely metrizable
kind: implication
hypotheses: [contractible, linearly-orderable]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology"
---
## Statement

Every [contractible](../properties/contractible.md) [linearly orderable](../properties/linearly-orderable.md) space is [completely metrizable](../properties/completely-metrizable.md).

## Proof

Let $X$ be contractible with the order topology of a linear order. By the proof that [contractible linearly orderable spaces are second countable](contractible-linearly-orderable-implies-second-countable.md), $X$ is connected and separable. So $X$ is [embeddable in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md) and hence [metrizable](embeddable-in-real-line-implies-metrizable.md). It is [locally compact](connected-linearly-orderable-implies-locally-compact.md) and so [weakly locally compact](locally-compact-implies-weakly-locally-compact.md), and [metrizable weakly locally compact spaces are completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md). $\blacksquare$
