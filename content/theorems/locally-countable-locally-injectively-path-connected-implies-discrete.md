---
name: Locally countable locally injectively path connected spaces are discrete
kind: implication
hypotheses: [locally-countable, locally-injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_locallyCountable_locallyInjectivelyPathConnected
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
space is [discrete](../properties/discrete.md).

## Proof

Fix $x$ and choose an open injectively path connected neighbourhood $V$
of $x$ inside a countable neighbourhood. If $V$ contained a second point,
an injective path joining them would inject $[0,1]$ into a countable set.
Thus $V = \{x\}$, so every singleton is open. $\blacksquare$
