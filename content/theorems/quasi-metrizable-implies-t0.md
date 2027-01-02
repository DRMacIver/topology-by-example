---
name: Every quasi-metrizable space is T₀
kind: implication
hypotheses: [quasi-metrizable]
conclusion: t0
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.t0
---
## Statement

Every [quasi-metrizable](../properties/quasi-metrizable.md) space is [T₀](../properties/t0.md).

## Proof

If two points belong to the same open sets, each lies in every forward ball about the other. Both directed distances vanish, so the points coincide. $\blacksquare$
