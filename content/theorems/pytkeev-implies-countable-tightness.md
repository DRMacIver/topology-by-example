---
name: The Pytkeev property implies countable tightness
kind: implication
hypotheses: [pytkeev]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.PytkeevSpace.countablyTight
---
## Statement

Every space with the [Pytkeev property](../properties/pytkeev.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $x\in\overline A\setminus A$, choose one point from each of
the witnessing infinite subsets of $A$. Every neighbourhood of $x$
contains one of these subsets and hence one of the chosen points.
If $x\in A$, the singleton $\{x\}$ suffices. $\blacksquare$
