---
name: Zero-dimensional Lindelöf spaces are ultraparacompact
kind: implication
hypotheses: [zero-dimensional, lindelof]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ultra_of_zero_lindelof
---
## Statement

Zero-dimensional Lindelöf spaces are ultraparacompact.

## Proof

Refine the given open cover by clopen sets and take a countable subcover. Enumerate it and remove from each member the union of its finitely many predecessors. The resulting sets are clopen and pairwise disjoint, and each point remains in the first member that contained it. $\blacksquare$
