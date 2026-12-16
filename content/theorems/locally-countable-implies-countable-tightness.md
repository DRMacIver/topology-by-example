---
name: Locally countable spaces have countable tightness
kind: implication
hypotheses: [locally-countable]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.LocallyCountableSpace.countablyTightSpace
cross_ids:
  pi-base: [T000186]
---
## Statement

Every [locally countable](../properties/locally-countable.md) space has
[countable tightness](../properties/countable-tightness.md).

## Proof

Let $x$ lie in the closure of $A$ and choose a countable neighbourhood $U$ of $x$.
For every neighbourhood $V$ of $x$, the neighbourhood $U \cap V$ meets $A$.
Thus $x$ lies in the closure of the countable subset $U \cap A$ of $A$.
$\blacksquare$
