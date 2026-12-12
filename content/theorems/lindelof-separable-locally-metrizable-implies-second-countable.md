---
name: Lindelöf separable locally metrizable spaces are second countable
kind: implication
hypotheses: [lindelof, separable, locally-metrizable]
conclusion: second-countable
status: lean
lean: TopologyByExample.LocalMore.second_of_local
---
## Statement

Lindelöf separable locally metrizable spaces are second countable.

## Proof

Cover the space by metrizable open sets and take a countable subcover.
Each of these open sets inherits separability, so it has a countable
base. The union of these bases is a countable base for the space. $\blacksquare$
