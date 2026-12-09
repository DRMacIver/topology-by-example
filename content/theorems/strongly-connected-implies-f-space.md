---
name: Every strongly connected space is an F-space
kind: implication
hypotheses: [strongly-connected]
conclusion: f-space
status: lean
lean: TopologyByExample.stronglyConnected_fSpace
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space is an [F-space](../properties/f-space.md).

## Proof

In a strongly connected space every continuous real-valued function is constant, so every cozero set is either $\emptyset$ or the whole space and is therefore closed. Hence any two disjoint cozero sets equal their own closures and have disjoint closures. $\blacksquare$
