---
name: First-countable T1 P-spaces are discrete
kind: implication
hypotheses:
- p-space
- first-countable
- t1
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discreteTopology
references:
- source: misra-1972
  locator: Section 4
---
## Statement

Every first-countable T₁ P-space is discrete.

## Proof

Fix $x$ and a countable open neighbourhood base at $x$. The intersection of the base is $\{x\}$: every other point is excluded by some neighbourhood, since the space is T₁. This intersection is open in a P-space. Thus every singleton is open. $\blacksquare$
