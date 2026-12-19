---
name: First countable spaces have countable strong fan tightness
kind: implication
hypotheses: [first-countable]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md) space has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x\in\overline{A_n}$ for all $n$. Take a decreasing countable
neighbourhood base $(U_n)$ at $x$ and choose $a_n\in A_n\cap U_n$.
Then $a_n\to x$, so $x$ belongs to the closure of the chosen points. $\blacksquare$
