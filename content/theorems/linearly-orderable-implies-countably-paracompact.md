---
name: Linearly orderable spaces are countably paracompact
kind: implication
hypotheses: [linearly-orderable]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.OrderTopology.countablyParacompactSpace
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

A linearly orderable space is [completely normal](linearly-orderable-implies-completely-normal.md), hence [normal](completely-normal-implies-normal.md), and it is [countably metacompact](linearly-orderable-implies-countably-metacompact.md). [Normal countably metacompact spaces are countably paracompact](normal-countably-metacompact-implies-countably-paracompact.md). $\blacksquare$
