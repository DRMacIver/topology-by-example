---
name: Countable R₀ spaces are $G_\delta$ spaces
kind: implication
hypotheses:
- countable
- r0
conclusion: gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.of_countable
cross_ids:
  pi-base:
  - T000261
---
## Statement

Countable R₀ spaces are $G_\delta$ spaces.

## Proof

In an R₀ space each open set contains the closure of every one of its points. Thus every open set is a countable union of closed sets. $\blacksquare$
