---
name: 'Paracompact Hausdorff spaces are Dieudonné complete'
kind: implication
hypotheses: [paracompact, t2]
conclusion: dieudonne-complete
status: lean
lean: TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2
---
## Statement

Every [paracompact](../properties/paracompact.md) [Hausdorff](../properties/t2.md) space is
[Dieudonné complete](../properties/dieudonne-complete.md). In particular so is every metrizable space, and
every strongly paracompact space that is Hausdorff.

## Proof

A paracompact Hausdorff space is [normal](paracompact-t2-implies-normal.md), and a normal paracompact space is
[fully T₄](normal-paracompact-implies-fully-t4.md). A Hausdorff space is T₁, hence R₀, so the space is
[Dieudonné complete](fully-t4-r0-implies-dieudonne-complete.md). $\blacksquare$
