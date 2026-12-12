---
name: Almost discrete T₁ spaces are strongly KC
kind: implication
hypotheses: [almost-discrete, t1]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_almostDiscrete_t1
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) [T₁](../properties/t1.md)
space is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $p$ be the unique nonisolated point. A subset containing $p$ has open
complement. A countably compact subset missing $p$ is discrete and therefore
finite, since an infinite discrete space has a countable open cover with no
finite subcover. Take countably many distinct singletons and the complement
of their union. In a T₁ space every finite set is closed. $\blacksquare$
