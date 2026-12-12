---
name: Countably tight T₁ P-spaces are discrete
kind: implication
hypotheses: [t1, p-space, countable-tightness]
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discrete_of_countablyTight
---
## Statement

Every [T₁](../properties/t1.md) [P-space](../properties/p-space.md) of
[countable tightness](../properties/countable-tightness.md) is [discrete](../properties/discrete.md).

## Proof

Every countable subset is closed, since its complement is a countable intersection
of open sets. Given $x\in\overline A$, choose a countable $C\subseteq A$ with
$x\in\overline C$. Then $x\in C\subseteq A$. Thus every subset is closed. $\blacksquare$
