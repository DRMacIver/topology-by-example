---
name: Connected spaces smaller than continuum are strongly connected
kind: implication
hypotheses: [connected, cardinality-less-than-c]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum
---
## Statement

Every [connected](../properties/connected.md) space of [cardinality less than continuum](../properties/cardinality-less-than-c.md) is [strongly connected](../properties/strongly-connected.md): every continuous real-valued function on it is constant.

## Proof

Suppose a continuous function $f:X\to\mathbb R$ takes distinct values $a<b$. Its image is connected, so it contains the interval $[a,b]$. That interval has cardinality $\mathfrak c$, whereas $|f(X)|\leq|X|<\mathfrak c$, a contradiction. Thus every such function is constant. $\blacksquare$
