---
name: Discrete spaces are ultrametrizable
kind: implication
hypotheses: [discrete]
conclusion: ultrametrizable
status: lean
lean: TopologyByExample.ultrametrizable_of_discrete
---
## Statement

Discrete spaces are ultrametrizable.

## Proof

Give distinct points distance one. Every open ball of radius one is a singleton, and the strong triangle inequality holds because at least one of the two steps between distinct points has length one. $\blacksquare$
