---
name: Locally countable spaces have countable tightness
kind: implication
hypotheses: [locally-countable]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.LocallyCountableSpace.countablyTight
---
## Statement

Every [locally countable](../properties/locally-countable.md) space
has [countable tightness](../properties/countable-tightness.md).

## Proof

If $x\in\overline A$, take a countable neighbourhood $U$ of $x$.
Every neighbourhood of $x$ still meets $A$ after intersection with
$U$, so $x$ lies in the closure of the countable set $A\cap U$. $\blacksquare$
