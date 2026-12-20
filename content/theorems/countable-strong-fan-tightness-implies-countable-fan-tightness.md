---
name: Single selections give finite selections at a closure point
kind: implication
hypotheses: [countable-strong-fan-tightness]
conclusion: countable-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.of_strong
---
## Statement

[Countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
implies [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Given $x\in\overline{A_n}$ for all $n$, choose $a_n\in A_n$ whose set
has $x$ in its closure. The finite sets $\{a_n\}$ have that same set
as their union. $\blacksquare$
