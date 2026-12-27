---
name: "An isolated point in an anti-Urysohn T₁ space"
kind: implication
hypotheses: [anti-urysohn, t1, has-isolated-point]
conclusion: subsingleton
status: lean
lean: TopologyByExample.AntiUrysohnSpace.subsingleton_of_isolated
---
## Statement

An [anti-Urysohn](../properties/anti-urysohn.md) [T₁](../properties/t1.md) space with an [isolated point](../properties/has-isolated-point.md) has [at most one point](../properties/subsingleton.md).

## Proof

The isolated singleton and its complement are both clopen. Their closures
are disjoint, so the complement must be empty. $\blacksquare$
