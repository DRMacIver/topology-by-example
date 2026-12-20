---
name: Countable fan tightness implies countable tightness
kind: implication
hypotheses: [countable-fan-tightness]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.FanTightness.countablyTight
---
## Statement

Every space with [countable fan tightness](../properties/countable-fan-tightness.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

For $x\in\overline A$, apply countable fan tightness to the constant
sequence $A_n=A$. The union of the selected finite sets is a countable
subset of $A$ whose closure contains $x$. $\blacksquare$
