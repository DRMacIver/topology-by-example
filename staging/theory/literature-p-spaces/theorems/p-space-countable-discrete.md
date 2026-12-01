---
name: Countable T1 P-spaces are discrete
kind: implication
hypotheses:
- p-space
- countable
- t1
conclusion: discrete
status: lean
lean: TopologyByExample.PSpace.discreteTopology_of_countable
references:
- source: misra-1972
  locator: Proposition 4.1, proof
---
## Statement

Every countable T₁ P-space is discrete.

## Proof

Every subset is countable, and hence [closed](p-space-countable-closed.md). Taking complements shows that every subset is open. $\blacksquare$
